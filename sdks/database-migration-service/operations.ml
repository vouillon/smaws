open Types
open Service_metadata

module AddTagsToResource = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_message) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_message) ->
        Json_serializers.add_tags_to_resource_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.AddTagsToResource" ~service
      ~output_deserializer:Json_deserializers.add_tags_to_resource_response_of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ApplyPendingMaintenanceAction = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : apply_pending_maintenance_action_message) -> [])
      ~input_serializer:(fun (request : apply_pending_maintenance_action_message) ->
        Json_serializers.apply_pending_maintenance_action_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ApplyPendingMaintenanceAction" ~service
      ~output_deserializer:Json_deserializers.apply_pending_maintenance_action_response_of_yojson
      ~error_deserializer

  let request context (request : apply_pending_maintenance_action_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : apply_pending_maintenance_action_message) =
    Smaws_Lib.Direct.call context operation request
end

module BatchStartRecommendations = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_start_recommendations_request) -> [])
      ~input_serializer:(fun (request : batch_start_recommendations_request) ->
        Json_serializers.batch_start_recommendations_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.BatchStartRecommendations" ~service
      ~output_deserializer:Json_deserializers.batch_start_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : batch_start_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_start_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMetadataModelConversion = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_metadata_model_conversion_message) -> [])
      ~input_serializer:(fun (request : cancel_metadata_model_conversion_message) ->
        Json_serializers.cancel_metadata_model_conversion_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CancelMetadataModelConversion" ~service
      ~output_deserializer:Json_deserializers.cancel_metadata_model_conversion_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_metadata_model_conversion_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_metadata_model_conversion_message) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMetadataModelCreation = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_metadata_model_creation_message) -> [])
      ~input_serializer:(fun (request : cancel_metadata_model_creation_message) ->
        Json_serializers.cancel_metadata_model_creation_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CancelMetadataModelCreation" ~service
      ~output_deserializer:Json_deserializers.cancel_metadata_model_creation_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_metadata_model_creation_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_metadata_model_creation_message) =
    Smaws_Lib.Direct.call context operation request
end

module CancelReplicationTaskAssessmentRun = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_replication_task_assessment_run_message) -> [])
      ~input_serializer:(fun (request : cancel_replication_task_assessment_run_message) ->
        Json_serializers.cancel_replication_task_assessment_run_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CancelReplicationTaskAssessmentRun" ~service
      ~output_deserializer:
        Json_deserializers.cancel_replication_task_assessment_run_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataMigration = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidOperationFault _ -> "com.amazonaws.databasemigrationservice#InvalidOperationFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidOperationFault" ->
          `InvalidOperationFault (Json_deserializers.invalid_operation_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_migration_message) -> [])
      ~input_serializer:(fun (request : create_data_migration_message) ->
        Json_serializers.create_data_migration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateDataMigration" ~service
      ~output_deserializer:Json_deserializers.create_data_migration_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataProvider = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_provider_message) -> [])
      ~input_serializer:(fun (request : create_data_provider_message) ->
        Json_serializers.create_data_provider_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateDataProvider" ~service
      ~output_deserializer:Json_deserializers.create_data_provider_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_provider_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_provider_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpoint = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_message) -> [])
      ~input_serializer:(fun (request : create_endpoint_message) ->
        Json_serializers.create_endpoint_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_response_of_yojson ~error_deserializer

  let request context (request : create_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventSubscription = struct
  let error_to_string = function
    | `KMSAccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#KMSAccessDeniedFault"
    | `KMSDisabledFault _ -> "com.amazonaws.databasemigrationservice#KMSDisabledFault"
    | `KMSInvalidStateFault _ -> "com.amazonaws.databasemigrationservice#KMSInvalidStateFault"
    | `KMSNotFoundFault _ -> "com.amazonaws.databasemigrationservice#KMSNotFoundFault"
    | `KMSThrottlingFault _ -> "com.amazonaws.databasemigrationservice#KMSThrottlingFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.databasemigrationservice#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.databasemigrationservice#SNSNoAuthorizationFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "KMSAccessDeniedFault" ->
          `KMSAccessDeniedFault (Json_deserializers.kms_access_denied_fault_of_yojson tree path)
      | _, "KMSDisabledFault" ->
          `KMSDisabledFault (Json_deserializers.kms_disabled_fault_of_yojson tree path)
      | _, "KMSInvalidStateFault" ->
          `KMSInvalidStateFault (Json_deserializers.kms_invalid_state_fault_of_yojson tree path)
      | _, "KMSNotFoundFault" ->
          `KMSNotFoundFault (Json_deserializers.kms_not_found_fault_of_yojson tree path)
      | _, "KMSThrottlingFault" ->
          `KMSThrottlingFault (Json_deserializers.kms_throttling_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "SNSInvalidTopicFault" ->
          `SNSInvalidTopicFault (Json_deserializers.sns_invalid_topic_fault_of_yojson tree path)
      | _, "SNSNoAuthorizationFault" ->
          `SNSNoAuthorizationFault
            (Json_deserializers.sns_no_authorization_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_event_subscription_message) -> [])
      ~input_serializer:(fun (request : create_event_subscription_message) ->
        Json_serializers.create_event_subscription_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateEventSubscription" ~service
      ~output_deserializer:Json_deserializers.create_event_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : create_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleetAdvisorCollector = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_fleet_advisor_collector_request) -> [])
      ~input_serializer:(fun (request : create_fleet_advisor_collector_request) ->
        Json_serializers.create_fleet_advisor_collector_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateFleetAdvisorCollector" ~service
      ~output_deserializer:Json_deserializers.create_fleet_advisor_collector_response_of_yojson
      ~error_deserializer

  let request context (request : create_fleet_advisor_collector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_advisor_collector_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceProfile = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_instance_profile_message) -> [])
      ~input_serializer:(fun (request : create_instance_profile_message) ->
        Json_serializers.create_instance_profile_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.create_instance_profile_response_of_yojson
      ~error_deserializer

  let request context (request : create_instance_profile_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_profile_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMigrationProject = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_migration_project_message) -> [])
      ~input_serializer:(fun (request : create_migration_project_message) ->
        Json_serializers.create_migration_project_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateMigrationProject" ~service
      ~output_deserializer:Json_deserializers.create_migration_project_response_of_yojson
      ~error_deserializer

  let request context (request : create_migration_project_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_migration_project_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplicationConfig = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.databasemigrationservice#InvalidSubnet"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ReplicationSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.databasemigrationservice#ReplicationSubnetGroupDoesNotCoverEnoughAZs"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ReplicationSubnetGroupDoesNotCoverEnoughAZs" ->
          `ReplicationSubnetGroupDoesNotCoverEnoughAZs
            (Json_deserializers.replication_subnet_group_does_not_cover_enough_a_zs_of_yojson tree
               path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_replication_config_message) -> [])
      ~input_serializer:(fun (request : create_replication_config_message) ->
        Json_serializers.create_replication_config_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateReplicationConfig" ~service
      ~output_deserializer:Json_deserializers.create_replication_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_replication_config_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replication_config_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplicationInstance = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InsufficientResourceCapacityFault _ ->
        "com.amazonaws.databasemigrationservice#InsufficientResourceCapacityFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.databasemigrationservice#InvalidSubnet"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ReplicationSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.databasemigrationservice#ReplicationSubnetGroupDoesNotCoverEnoughAZs"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `StorageQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InsufficientResourceCapacityFault" ->
          `InsufficientResourceCapacityFault
            (Json_deserializers.insufficient_resource_capacity_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ReplicationSubnetGroupDoesNotCoverEnoughAZs" ->
          `ReplicationSubnetGroupDoesNotCoverEnoughAZs
            (Json_deserializers.replication_subnet_group_does_not_cover_enough_a_zs_of_yojson tree
               path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "StorageQuotaExceededFault" ->
          `StorageQuotaExceededFault
            (Json_deserializers.storage_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_replication_instance_message) -> [])
      ~input_serializer:(fun (request : create_replication_instance_message) ->
        Json_serializers.create_replication_instance_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateReplicationInstance" ~service
      ~output_deserializer:Json_deserializers.create_replication_instance_response_of_yojson
      ~error_deserializer

  let request context (request : create_replication_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replication_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplicationSubnetGroup = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidSubnet _ -> "com.amazonaws.databasemigrationservice#InvalidSubnet"
    | `ReplicationSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.databasemigrationservice#ReplicationSubnetGroupDoesNotCoverEnoughAZs"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "ReplicationSubnetGroupDoesNotCoverEnoughAZs" ->
          `ReplicationSubnetGroupDoesNotCoverEnoughAZs
            (Json_deserializers.replication_subnet_group_does_not_cover_enough_a_zs_of_yojson tree
               path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_replication_subnet_group_message) -> [])
      ~input_serializer:(fun (request : create_replication_subnet_group_message) ->
        Json_serializers.create_replication_subnet_group_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateReplicationSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.create_replication_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_replication_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replication_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplicationTask = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_replication_task_message) -> [])
      ~input_serializer:(fun (request : create_replication_task_message) ->
        Json_serializers.create_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.CreateReplicationTask" ~service
      ~output_deserializer:Json_deserializers.create_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : create_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCertificate = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_certificate_message) -> [])
      ~input_serializer:(fun (request : delete_certificate_message) ->
        Json_serializers.delete_certificate_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteCertificate" ~service
      ~output_deserializer:Json_deserializers.delete_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : delete_certificate_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_certificate_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_message) -> [])
      ~input_serializer:(fun (request : delete_connection_message) ->
        Json_serializers.delete_connection_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataMigration = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_migration_message) -> [])
      ~input_serializer:(fun (request : delete_data_migration_message) ->
        Json_serializers.delete_data_migration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteDataMigration" ~service
      ~output_deserializer:Json_deserializers.delete_data_migration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_data_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataProvider = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_provider_message) -> [])
      ~input_serializer:(fun (request : delete_data_provider_message) ->
        Json_serializers.delete_data_provider_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteDataProvider" ~service
      ~output_deserializer:Json_deserializers.delete_data_provider_response_of_yojson
      ~error_deserializer

  let request context (request : delete_data_provider_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_provider_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpoint = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_message) -> [])
      ~input_serializer:(fun (request : delete_endpoint_message) ->
        Json_serializers.delete_endpoint_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_endpoint_response_of_yojson ~error_deserializer

  let request context (request : delete_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventSubscription = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_event_subscription_message) -> [])
      ~input_serializer:(fun (request : delete_event_subscription_message) ->
        Json_serializers.delete_event_subscription_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteEventSubscription" ~service
      ~output_deserializer:Json_deserializers.delete_event_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : delete_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleetAdvisorCollector = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `CollectorNotFoundFault _ -> "com.amazonaws.databasemigrationservice#CollectorNotFoundFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "CollectorNotFoundFault" ->
          `CollectorNotFoundFault (Json_deserializers.collector_not_found_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_collector_request) -> [])
      ~input_serializer:(fun (request : delete_collector_request) ->
        Json_serializers.delete_collector_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteFleetAdvisorCollector" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_collector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_collector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleetAdvisorDatabases = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidOperationFault _ -> "com.amazonaws.databasemigrationservice#InvalidOperationFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidOperationFault" ->
          `InvalidOperationFault (Json_deserializers.invalid_operation_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_fleet_advisor_databases_request) -> [])
      ~input_serializer:(fun (request : delete_fleet_advisor_databases_request) ->
        Json_serializers.delete_fleet_advisor_databases_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteFleetAdvisorDatabases" ~service
      ~output_deserializer:Json_deserializers.delete_fleet_advisor_databases_response_of_yojson
      ~error_deserializer

  let request context (request : delete_fleet_advisor_databases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleet_advisor_databases_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceProfile = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_instance_profile_message) -> [])
      ~input_serializer:(fun (request : delete_instance_profile_message) ->
        Json_serializers.delete_instance_profile_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.delete_instance_profile_response_of_yojson
      ~error_deserializer

  let request context (request : delete_instance_profile_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_profile_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMigrationProject = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_migration_project_message) -> [])
      ~input_serializer:(fun (request : delete_migration_project_message) ->
        Json_serializers.delete_migration_project_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteMigrationProject" ~service
      ~output_deserializer:Json_deserializers.delete_migration_project_response_of_yojson
      ~error_deserializer

  let request context (request : delete_migration_project_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_migration_project_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationConfig = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_replication_config_message) -> [])
      ~input_serializer:(fun (request : delete_replication_config_message) ->
        Json_serializers.delete_replication_config_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteReplicationConfig" ~service
      ~output_deserializer:Json_deserializers.delete_replication_config_response_of_yojson
      ~error_deserializer

  let request context (request : delete_replication_config_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_config_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationInstance = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_replication_instance_message) -> [])
      ~input_serializer:(fun (request : delete_replication_instance_message) ->
        Json_serializers.delete_replication_instance_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteReplicationInstance" ~service
      ~output_deserializer:Json_deserializers.delete_replication_instance_response_of_yojson
      ~error_deserializer

  let request context (request : delete_replication_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationSubnetGroup = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_replication_subnet_group_message) -> [])
      ~input_serializer:(fun (request : delete_replication_subnet_group_message) ->
        Json_serializers.delete_replication_subnet_group_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteReplicationSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.delete_replication_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_replication_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationTask = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_replication_task_message) -> [])
      ~input_serializer:(fun (request : delete_replication_task_message) ->
        Json_serializers.delete_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteReplicationTask" ~service
      ~output_deserializer:Json_deserializers.delete_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : delete_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationTaskAssessmentRun = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_replication_task_assessment_run_message) -> [])
      ~input_serializer:(fun (request : delete_replication_task_assessment_run_message) ->
        Json_serializers.delete_replication_task_assessment_run_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DeleteReplicationTaskAssessmentRun" ~service
      ~output_deserializer:
        Json_deserializers.delete_replication_task_assessment_run_response_of_yojson
      ~error_deserializer

  let request context (request : delete_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_attributes_message) -> [])
      ~input_serializer:(fun (request : describe_account_attributes_message) ->
        Json_serializers.describe_account_attributes_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeAccountAttributes" ~service
      ~output_deserializer:Json_deserializers.describe_account_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_attributes_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_attributes_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicableIndividualAssessments = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_applicable_individual_assessments_message) -> [])
      ~input_serializer:(fun (request : describe_applicable_individual_assessments_message) ->
        Json_serializers.describe_applicable_individual_assessments_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeApplicableIndividualAssessments" ~service
      ~output_deserializer:
        Json_deserializers.describe_applicable_individual_assessments_response_of_yojson
      ~error_deserializer

  let request context (request : describe_applicable_individual_assessments_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_applicable_individual_assessments_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_applicable_individual_assessments_message)
          (output : describe_applicable_individual_assessments_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_applicable_individual_assessments_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeCertificates = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_certificates_message) -> [])
      ~input_serializer:(fun (request : describe_certificates_message) ->
        Json_serializers.describe_certificates_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeCertificates" ~service
      ~output_deserializer:Json_deserializers.describe_certificates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_certificates_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificates_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_certificates_message) (output : describe_certificates_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_certificates_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeConnections = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connections_message) -> [])
      ~input_serializer:(fun (request : describe_connections_message) ->
        Json_serializers.describe_connections_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeConnections" ~service
      ~output_deserializer:Json_deserializers.describe_connections_response_of_yojson
      ~error_deserializer

  let request context (request : describe_connections_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connections_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_connections_message) (output : describe_connections_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_connections_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeConversionConfiguration = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_conversion_configuration_message) -> [])
      ~input_serializer:(fun (request : describe_conversion_configuration_message) ->
        Json_serializers.describe_conversion_configuration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeConversionConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_conversion_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_conversion_configuration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conversion_configuration_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataMigrations = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_data_migrations_message) -> [])
      ~input_serializer:(fun (request : describe_data_migrations_message) ->
        Json_serializers.describe_data_migrations_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeDataMigrations" ~service
      ~output_deserializer:Json_deserializers.describe_data_migrations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_migrations_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_migrations_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_data_migrations_message)
          (output : describe_data_migrations_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_data_migrations_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_data_migrations_response) =
    match output.data_migrations with Some items -> items | None -> []
end

module DescribeDataProviders = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_data_providers_message) -> [])
      ~input_serializer:(fun (request : describe_data_providers_message) ->
        Json_serializers.describe_data_providers_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeDataProviders" ~service
      ~output_deserializer:Json_deserializers.describe_data_providers_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_providers_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_providers_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_data_providers_message)
          (output : describe_data_providers_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_data_providers_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEndpointSettings = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_settings_message) -> [])
      ~input_serializer:(fun (request : describe_endpoint_settings_message) ->
        Json_serializers.describe_endpoint_settings_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEndpointSettings" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_settings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_settings_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_settings_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_endpoint_settings_message)
          (output : describe_endpoint_settings_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_endpoint_settings_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEndpointTypes = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_types_message) -> [])
      ~input_serializer:(fun (request : describe_endpoint_types_message) ->
        Json_serializers.describe_endpoint_types_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEndpointTypes" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_types_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_types_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_types_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_endpoint_types_message)
          (output : describe_endpoint_types_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_endpoint_types_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEndpoints = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoints_message) -> [])
      ~input_serializer:(fun (request : describe_endpoints_message) ->
        Json_serializers.describe_endpoints_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEndpoints" ~service
      ~output_deserializer:Json_deserializers.describe_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoints_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoints_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_endpoints_message) (output : describe_endpoints_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_endpoints_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEngineVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_engine_versions_message) -> [])
      ~input_serializer:(fun (request : describe_engine_versions_message) ->
        Json_serializers.describe_engine_versions_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEngineVersions" ~service
      ~output_deserializer:Json_deserializers.describe_engine_versions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_engine_versions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_engine_versions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_engine_versions_message)
          (output : describe_engine_versions_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_engine_versions_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEventCategories = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_categories_message) -> [])
      ~input_serializer:(fun (request : describe_event_categories_message) ->
        Json_serializers.describe_event_categories_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEventCategories" ~service
      ~output_deserializer:Json_deserializers.describe_event_categories_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_categories_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_categories_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventSubscriptions = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_subscriptions_message) -> [])
      ~input_serializer:(fun (request : describe_event_subscriptions_message) ->
        Json_serializers.describe_event_subscriptions_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEventSubscriptions" ~service
      ~output_deserializer:Json_deserializers.describe_event_subscriptions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_event_subscriptions_message)
          (output : describe_event_subscriptions_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeEvents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_events_message) -> [])
      ~input_serializer:(fun (request : describe_events_message) ->
        Json_serializers.describe_events_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeEvents" ~service
      ~output_deserializer:Json_deserializers.describe_events_response_of_yojson ~error_deserializer

  let request context (request : describe_events_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_message) (output : describe_events_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_events_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeExtensionPackAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_extension_pack_associations_message) -> [])
      ~input_serializer:(fun (request : describe_extension_pack_associations_message) ->
        Json_serializers.describe_extension_pack_associations_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeExtensionPackAssociations" ~service
      ~output_deserializer:
        Json_deserializers.describe_extension_pack_associations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_extension_pack_associations_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_extension_pack_associations_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_extension_pack_associations_message)
          (output : describe_extension_pack_associations_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_extension_pack_associations_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetAdvisorCollectors = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_advisor_collectors_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_advisor_collectors_request) ->
        Json_serializers.describe_fleet_advisor_collectors_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeFleetAdvisorCollectors" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_advisor_collectors_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_advisor_collectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_advisor_collectors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_advisor_collectors_request)
          (output : describe_fleet_advisor_collectors_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_advisor_collectors_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetAdvisorDatabases = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_advisor_databases_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_advisor_databases_request) ->
        Json_serializers.describe_fleet_advisor_databases_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeFleetAdvisorDatabases" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_advisor_databases_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_advisor_databases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_advisor_databases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_advisor_databases_request)
          (output : describe_fleet_advisor_databases_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_advisor_databases_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetAdvisorLsaAnalysis = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_advisor_lsa_analysis_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_advisor_lsa_analysis_request) ->
        Json_serializers.describe_fleet_advisor_lsa_analysis_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeFleetAdvisorLsaAnalysis" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_advisor_lsa_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_advisor_lsa_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_advisor_lsa_analysis_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_advisor_lsa_analysis_request)
          (output : describe_fleet_advisor_lsa_analysis_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_advisor_lsa_analysis_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetAdvisorSchemaObjectSummary = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_advisor_schema_object_summary_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_advisor_schema_object_summary_request) ->
        Json_serializers.describe_fleet_advisor_schema_object_summary_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeFleetAdvisorSchemaObjectSummary" ~service
      ~output_deserializer:
        Json_deserializers.describe_fleet_advisor_schema_object_summary_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_advisor_schema_object_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_advisor_schema_object_summary_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_advisor_schema_object_summary_request)
          (output : describe_fleet_advisor_schema_object_summary_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_advisor_schema_object_summary_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeFleetAdvisorSchemas = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fleet_advisor_schemas_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_advisor_schemas_request) ->
        Json_serializers.describe_fleet_advisor_schemas_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeFleetAdvisorSchemas" ~service
      ~output_deserializer:Json_deserializers.describe_fleet_advisor_schemas_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fleet_advisor_schemas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_advisor_schemas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_fleet_advisor_schemas_request)
          (output : describe_fleet_advisor_schemas_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_fleet_advisor_schemas_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeInstanceProfiles = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_instance_profiles_message) -> [])
      ~input_serializer:(fun (request : describe_instance_profiles_message) ->
        Json_serializers.describe_instance_profiles_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeInstanceProfiles" ~service
      ~output_deserializer:Json_deserializers.describe_instance_profiles_response_of_yojson
      ~error_deserializer

  let request context (request : describe_instance_profiles_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_profiles_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_profiles_message)
          (output : describe_instance_profiles_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_instance_profiles_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMetadataModel = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_message) ->
        Json_serializers.describe_metadata_model_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModel" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMetadataModelAssessments = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_assessments_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_assessments_message) ->
        Json_serializers.describe_metadata_model_assessments_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelAssessments" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_assessments_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_assessments_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_assessments_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_assessments_message)
          (output : describe_metadata_model_assessments_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_assessments_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMetadataModelChildren = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_children_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_children_message) ->
        Json_serializers.describe_metadata_model_children_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelChildren" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_children_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_children_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_children_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_children_message)
          (output : describe_metadata_model_children_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_children_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_metadata_model_children_response) =
    match output.metadata_model_children with Some items -> items | None -> []
end

module DescribeMetadataModelConversions = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_conversions_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_conversions_message) ->
        Json_serializers.describe_metadata_model_conversions_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelConversions" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_conversions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_conversions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_conversions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_conversions_message)
          (output : describe_metadata_model_conversions_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_conversions_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMetadataModelCreations = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_creations_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_creations_message) ->
        Json_serializers.describe_metadata_model_creations_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelCreations" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_creations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_creations_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_creations_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_creations_message)
          (output : describe_metadata_model_creations_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_creations_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_metadata_model_creations_response) =
    match output.requests with Some items -> items | None -> []
end

module DescribeMetadataModelExportsAsScript = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_exports_as_script_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_exports_as_script_message) ->
        Json_serializers.describe_metadata_model_exports_as_script_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelExportsAsScript" ~service
      ~output_deserializer:
        Json_deserializers.describe_metadata_model_exports_as_script_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_exports_as_script_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_exports_as_script_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_exports_as_script_message)
          (output : describe_metadata_model_exports_as_script_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_exports_as_script_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMetadataModelExportsToTarget = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_exports_to_target_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_exports_to_target_message) ->
        Json_serializers.describe_metadata_model_exports_to_target_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelExportsToTarget" ~service
      ~output_deserializer:
        Json_deserializers.describe_metadata_model_exports_to_target_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_exports_to_target_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_exports_to_target_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_exports_to_target_message)
          (output : describe_metadata_model_exports_to_target_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_exports_to_target_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMetadataModelImports = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metadata_model_imports_message) -> [])
      ~input_serializer:(fun (request : describe_metadata_model_imports_message) ->
        Json_serializers.describe_metadata_model_imports_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMetadataModelImports" ~service
      ~output_deserializer:Json_deserializers.describe_metadata_model_imports_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metadata_model_imports_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metadata_model_imports_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metadata_model_imports_message)
          (output : describe_metadata_model_imports_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_metadata_model_imports_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeMigrationProjects = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_migration_projects_message) -> [])
      ~input_serializer:(fun (request : describe_migration_projects_message) ->
        Json_serializers.describe_migration_projects_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeMigrationProjects" ~service
      ~output_deserializer:Json_deserializers.describe_migration_projects_response_of_yojson
      ~error_deserializer

  let request context (request : describe_migration_projects_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_migration_projects_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_migration_projects_message)
          (output : describe_migration_projects_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_migration_projects_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeOrderableReplicationInstances = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_orderable_replication_instances_message) -> [])
      ~input_serializer:(fun (request : describe_orderable_replication_instances_message) ->
        Json_serializers.describe_orderable_replication_instances_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeOrderableReplicationInstances" ~service
      ~output_deserializer:
        Json_deserializers.describe_orderable_replication_instances_response_of_yojson
      ~error_deserializer

  let request context (request : describe_orderable_replication_instances_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_orderable_replication_instances_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_orderable_replication_instances_message)
          (output : describe_orderable_replication_instances_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_orderable_replication_instances_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribePendingMaintenanceActions = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pending_maintenance_actions_message) -> [])
      ~input_serializer:(fun (request : describe_pending_maintenance_actions_message) ->
        Json_serializers.describe_pending_maintenance_actions_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribePendingMaintenanceActions" ~service
      ~output_deserializer:
        Json_deserializers.describe_pending_maintenance_actions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_pending_maintenance_actions_message)
          (output : describe_pending_maintenance_actions_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeRecommendationLimitations = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_recommendation_limitations_request) -> [])
      ~input_serializer:(fun (request : describe_recommendation_limitations_request) ->
        Json_serializers.describe_recommendation_limitations_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeRecommendationLimitations" ~service
      ~output_deserializer:Json_deserializers.describe_recommendation_limitations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_recommendation_limitations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_recommendation_limitations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_recommendation_limitations_request)
          (output : describe_recommendation_limitations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_recommendation_limitations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeRecommendations = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_recommendations_request) -> [])
      ~input_serializer:(fun (request : describe_recommendations_request) ->
        Json_serializers.describe_recommendations_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeRecommendations" ~service
      ~output_deserializer:Json_deserializers.describe_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_recommendations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_recommendations_request)
          (output : describe_recommendations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_recommendations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeRefreshSchemasStatus = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_refresh_schemas_status_message) -> [])
      ~input_serializer:(fun (request : describe_refresh_schemas_status_message) ->
        Json_serializers.describe_refresh_schemas_status_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeRefreshSchemasStatus" ~service
      ~output_deserializer:Json_deserializers.describe_refresh_schemas_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_refresh_schemas_status_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_refresh_schemas_status_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReplicationConfigs = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_configs_message) -> [])
      ~input_serializer:(fun (request : describe_replication_configs_message) ->
        Json_serializers.describe_replication_configs_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationConfigs" ~service
      ~output_deserializer:Json_deserializers.describe_replication_configs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_configs_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_configs_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_configs_message)
          (output : describe_replication_configs_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_configs_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationInstanceTaskLogs = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_instance_task_logs_message) -> [])
      ~input_serializer:(fun (request : describe_replication_instance_task_logs_message) ->
        Json_serializers.describe_replication_instance_task_logs_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationInstanceTaskLogs" ~service
      ~output_deserializer:
        Json_deserializers.describe_replication_instance_task_logs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_instance_task_logs_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_instance_task_logs_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_instance_task_logs_message)
          (output : describe_replication_instance_task_logs_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_instance_task_logs_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationInstances = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_instances_message) -> [])
      ~input_serializer:(fun (request : describe_replication_instances_message) ->
        Json_serializers.describe_replication_instances_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationInstances" ~service
      ~output_deserializer:Json_deserializers.describe_replication_instances_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_instances_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_instances_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_instances_message)
          (output : describe_replication_instances_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_instances_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationSubnetGroups = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_subnet_groups_message) -> [])
      ~input_serializer:(fun (request : describe_replication_subnet_groups_message) ->
        Json_serializers.describe_replication_subnet_groups_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationSubnetGroups" ~service
      ~output_deserializer:Json_deserializers.describe_replication_subnet_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_subnet_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_subnet_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_subnet_groups_message)
          (output : describe_replication_subnet_groups_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_subnet_groups_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationTableStatistics = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_table_statistics_message) -> [])
      ~input_serializer:(fun (request : describe_replication_table_statistics_message) ->
        Json_serializers.describe_replication_table_statistics_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationTableStatistics" ~service
      ~output_deserializer:
        Json_deserializers.describe_replication_table_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_table_statistics_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_table_statistics_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_table_statistics_message)
          (output : describe_replication_table_statistics_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_table_statistics_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationTaskAssessmentResults = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_task_assessment_results_message) -> [])
      ~input_serializer:(fun (request : describe_replication_task_assessment_results_message) ->
        Json_serializers.describe_replication_task_assessment_results_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationTaskAssessmentResults" ~service
      ~output_deserializer:
        Json_deserializers.describe_replication_task_assessment_results_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_task_assessment_results_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_task_assessment_results_message)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_task_assessment_results_message)
          (output : describe_replication_task_assessment_results_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_task_assessment_results_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationTaskAssessmentRuns = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_task_assessment_runs_message) -> [])
      ~input_serializer:(fun (request : describe_replication_task_assessment_runs_message) ->
        Json_serializers.describe_replication_task_assessment_runs_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationTaskAssessmentRuns" ~service
      ~output_deserializer:
        Json_deserializers.describe_replication_task_assessment_runs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_task_assessment_runs_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_task_assessment_runs_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_task_assessment_runs_message)
          (output : describe_replication_task_assessment_runs_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_task_assessment_runs_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationTaskIndividualAssessments = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_task_individual_assessments_message) -> [])
      ~input_serializer:(fun (request : describe_replication_task_individual_assessments_message) ->
        Json_serializers.describe_replication_task_individual_assessments_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationTaskIndividualAssessments" ~service
      ~output_deserializer:
        Json_deserializers.describe_replication_task_individual_assessments_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_task_individual_assessments_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_replication_task_individual_assessments_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_task_individual_assessments_message)
          (output : describe_replication_task_individual_assessments_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_task_individual_assessments_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplicationTasks = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replication_tasks_message) -> [])
      ~input_serializer:(fun (request : describe_replication_tasks_message) ->
        Json_serializers.describe_replication_tasks_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplicationTasks" ~service
      ~output_deserializer:Json_deserializers.describe_replication_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replication_tasks_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_tasks_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_tasks_message)
          (output : describe_replication_tasks_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_tasks_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeReplications = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_replications_message) -> [])
      ~input_serializer:(fun (request : describe_replications_message) ->
        Json_serializers.describe_replications_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeReplications" ~service
      ~output_deserializer:Json_deserializers.describe_replications_response_of_yojson
      ~error_deserializer

  let request context (request : describe_replications_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replications_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replications_message) (output : describe_replications_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replications_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeSchemas = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_schemas_message) -> [])
      ~input_serializer:(fun (request : describe_schemas_message) ->
        Json_serializers.describe_schemas_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeSchemas" ~service
      ~output_deserializer:Json_deserializers.describe_schemas_response_of_yojson
      ~error_deserializer

  let request context (request : describe_schemas_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_schemas_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_schemas_message) (output : describe_schemas_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_schemas_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeTableStatistics = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_table_statistics_message) -> [])
      ~input_serializer:(fun (request : describe_table_statistics_message) ->
        Json_serializers.describe_table_statistics_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.DescribeTableStatistics" ~service
      ~output_deserializer:Json_deserializers.describe_table_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : describe_table_statistics_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_table_statistics_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_table_statistics_message)
          (output : describe_table_statistics_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_table_statistics_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module ExportMetadataModelAssessment = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_metadata_model_assessment_message) -> [])
      ~input_serializer:(fun (request : export_metadata_model_assessment_message) ->
        Json_serializers.export_metadata_model_assessment_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ExportMetadataModelAssessment" ~service
      ~output_deserializer:Json_deserializers.export_metadata_model_assessment_response_of_yojson
      ~error_deserializer

  let request context (request : export_metadata_model_assessment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_metadata_model_assessment_message) =
    Smaws_Lib.Direct.call context operation request
end

module GetTargetSelectionRules = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_target_selection_rules_message) -> [])
      ~input_serializer:(fun (request : get_target_selection_rules_message) ->
        Json_serializers.get_target_selection_rules_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.GetTargetSelectionRules" ~service
      ~output_deserializer:Json_deserializers.get_target_selection_rules_response_of_yojson
      ~error_deserializer

  let request context (request : get_target_selection_rules_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_target_selection_rules_message) =
    Smaws_Lib.Direct.call context operation request
end

module ImportCertificate = struct
  let error_to_string = function
    | `InvalidCertificateFault _ -> "com.amazonaws.databasemigrationservice#InvalidCertificateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidCertificateFault" ->
          `InvalidCertificateFault
            (Json_deserializers.invalid_certificate_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_certificate_message) -> [])
      ~input_serializer:(fun (request : import_certificate_message) ->
        Json_serializers.import_certificate_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ImportCertificate" ~service
      ~output_deserializer:Json_deserializers.import_certificate_response_of_yojson
      ~error_deserializer

  let request context (request : import_certificate_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_certificate_message) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_message) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_message) ->
        Json_serializers.list_tags_for_resource_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyConversionConfiguration = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_conversion_configuration_message) -> [])
      ~input_serializer:(fun (request : modify_conversion_configuration_message) ->
        Json_serializers.modify_conversion_configuration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyConversionConfiguration" ~service
      ~output_deserializer:Json_deserializers.modify_conversion_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : modify_conversion_configuration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_conversion_configuration_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDataMigration = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_data_migration_message) -> [])
      ~input_serializer:(fun (request : modify_data_migration_message) ->
        Json_serializers.modify_data_migration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyDataMigration" ~service
      ~output_deserializer:Json_deserializers.modify_data_migration_response_of_yojson
      ~error_deserializer

  let request context (request : modify_data_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_data_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDataProvider = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_data_provider_message) -> [])
      ~input_serializer:(fun (request : modify_data_provider_message) ->
        Json_serializers.modify_data_provider_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyDataProvider" ~service
      ~output_deserializer:Json_deserializers.modify_data_provider_response_of_yojson
      ~error_deserializer

  let request context (request : modify_data_provider_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_data_provider_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyEndpoint = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_endpoint_message) -> [])
      ~input_serializer:(fun (request : modify_endpoint_message) ->
        Json_serializers.modify_endpoint_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyEndpoint" ~service
      ~output_deserializer:Json_deserializers.modify_endpoint_response_of_yojson ~error_deserializer

  let request context (request : modify_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyEventSubscription = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `KMSAccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#KMSAccessDeniedFault"
    | `KMSDisabledFault _ -> "com.amazonaws.databasemigrationservice#KMSDisabledFault"
    | `KMSInvalidStateFault _ -> "com.amazonaws.databasemigrationservice#KMSInvalidStateFault"
    | `KMSNotFoundFault _ -> "com.amazonaws.databasemigrationservice#KMSNotFoundFault"
    | `KMSThrottlingFault _ -> "com.amazonaws.databasemigrationservice#KMSThrottlingFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.databasemigrationservice#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.databasemigrationservice#SNSNoAuthorizationFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "KMSAccessDeniedFault" ->
          `KMSAccessDeniedFault (Json_deserializers.kms_access_denied_fault_of_yojson tree path)
      | _, "KMSDisabledFault" ->
          `KMSDisabledFault (Json_deserializers.kms_disabled_fault_of_yojson tree path)
      | _, "KMSInvalidStateFault" ->
          `KMSInvalidStateFault (Json_deserializers.kms_invalid_state_fault_of_yojson tree path)
      | _, "KMSNotFoundFault" ->
          `KMSNotFoundFault (Json_deserializers.kms_not_found_fault_of_yojson tree path)
      | _, "KMSThrottlingFault" ->
          `KMSThrottlingFault (Json_deserializers.kms_throttling_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "SNSInvalidTopicFault" ->
          `SNSInvalidTopicFault (Json_deserializers.sns_invalid_topic_fault_of_yojson tree path)
      | _, "SNSNoAuthorizationFault" ->
          `SNSNoAuthorizationFault
            (Json_deserializers.sns_no_authorization_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_event_subscription_message) -> [])
      ~input_serializer:(fun (request : modify_event_subscription_message) ->
        Json_serializers.modify_event_subscription_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyEventSubscription" ~service
      ~output_deserializer:Json_deserializers.modify_event_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : modify_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceProfile = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_instance_profile_message) -> [])
      ~input_serializer:(fun (request : modify_instance_profile_message) ->
        Json_serializers.modify_instance_profile_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyInstanceProfile" ~service
      ~output_deserializer:Json_deserializers.modify_instance_profile_response_of_yojson
      ~error_deserializer

  let request context (request : modify_instance_profile_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_profile_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyMigrationProject = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_migration_project_message) -> [])
      ~input_serializer:(fun (request : modify_migration_project_message) ->
        Json_serializers.modify_migration_project_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyMigrationProject" ~service
      ~output_deserializer:Json_deserializers.modify_migration_project_response_of_yojson
      ~error_deserializer

  let request context (request : modify_migration_project_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_migration_project_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationConfig = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.databasemigrationservice#InvalidSubnet"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ReplicationSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.databasemigrationservice#ReplicationSubnetGroupDoesNotCoverEnoughAZs"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ReplicationSubnetGroupDoesNotCoverEnoughAZs" ->
          `ReplicationSubnetGroupDoesNotCoverEnoughAZs
            (Json_deserializers.replication_subnet_group_does_not_cover_enough_a_zs_of_yojson tree
               path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_replication_config_message) -> [])
      ~input_serializer:(fun (request : modify_replication_config_message) ->
        Json_serializers.modify_replication_config_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyReplicationConfig" ~service
      ~output_deserializer:Json_deserializers.modify_replication_config_response_of_yojson
      ~error_deserializer

  let request context (request : modify_replication_config_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_config_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationInstance = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InsufficientResourceCapacityFault _ ->
        "com.amazonaws.databasemigrationservice#InsufficientResourceCapacityFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `StorageQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#StorageQuotaExceededFault"
    | `UpgradeDependencyFailureFault _ ->
        "com.amazonaws.databasemigrationservice#UpgradeDependencyFailureFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InsufficientResourceCapacityFault" ->
          `InsufficientResourceCapacityFault
            (Json_deserializers.insufficient_resource_capacity_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "StorageQuotaExceededFault" ->
          `StorageQuotaExceededFault
            (Json_deserializers.storage_quota_exceeded_fault_of_yojson tree path)
      | _, "UpgradeDependencyFailureFault" ->
          `UpgradeDependencyFailureFault
            (Json_deserializers.upgrade_dependency_failure_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_replication_instance_message) -> [])
      ~input_serializer:(fun (request : modify_replication_instance_message) ->
        Json_serializers.modify_replication_instance_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyReplicationInstance" ~service
      ~output_deserializer:Json_deserializers.modify_replication_instance_response_of_yojson
      ~error_deserializer

  let request context (request : modify_replication_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationSubnetGroup = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidSubnet _ -> "com.amazonaws.databasemigrationservice#InvalidSubnet"
    | `ReplicationSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.databasemigrationservice#ReplicationSubnetGroupDoesNotCoverEnoughAZs"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `SubnetAlreadyInUse _ -> "com.amazonaws.databasemigrationservice#SubnetAlreadyInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "ReplicationSubnetGroupDoesNotCoverEnoughAZs" ->
          `ReplicationSubnetGroupDoesNotCoverEnoughAZs
            (Json_deserializers.replication_subnet_group_does_not_cover_enough_a_zs_of_yojson tree
               path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "SubnetAlreadyInUse" ->
          `SubnetAlreadyInUse (Json_deserializers.subnet_already_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_replication_subnet_group_message) -> [])
      ~input_serializer:(fun (request : modify_replication_subnet_group_message) ->
        Json_serializers.modify_replication_subnet_group_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyReplicationSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.modify_replication_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : modify_replication_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationTask = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_replication_task_message) -> [])
      ~input_serializer:(fun (request : modify_replication_task_message) ->
        Json_serializers.modify_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ModifyReplicationTask" ~service
      ~output_deserializer:Json_deserializers.modify_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : modify_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module MoveReplicationTask = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : move_replication_task_message) -> [])
      ~input_serializer:(fun (request : move_replication_task_message) ->
        Json_serializers.move_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.MoveReplicationTask" ~service
      ~output_deserializer:Json_deserializers.move_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : move_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : move_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebootReplicationInstance = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reboot_replication_instance_message) -> [])
      ~input_serializer:(fun (request : reboot_replication_instance_message) ->
        Json_serializers.reboot_replication_instance_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.RebootReplicationInstance" ~service
      ~output_deserializer:Json_deserializers.reboot_replication_instance_response_of_yojson
      ~error_deserializer

  let request context (request : reboot_replication_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_replication_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module RefreshSchemas = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : refresh_schemas_message) -> [])
      ~input_serializer:(fun (request : refresh_schemas_message) ->
        Json_serializers.refresh_schemas_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.RefreshSchemas" ~service
      ~output_deserializer:Json_deserializers.refresh_schemas_response_of_yojson ~error_deserializer

  let request context (request : refresh_schemas_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : refresh_schemas_message) =
    Smaws_Lib.Direct.call context operation request
end

module ReloadReplicationTables = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reload_replication_tables_message) -> [])
      ~input_serializer:(fun (request : reload_replication_tables_message) ->
        Json_serializers.reload_replication_tables_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ReloadReplicationTables" ~service
      ~output_deserializer:Json_deserializers.reload_replication_tables_response_of_yojson
      ~error_deserializer

  let request context (request : reload_replication_tables_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reload_replication_tables_message) =
    Smaws_Lib.Direct.call context operation request
end

module ReloadTables = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reload_tables_message) -> [])
      ~input_serializer:(fun (request : reload_tables_message) ->
        Json_serializers.reload_tables_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.ReloadTables" ~service
      ~output_deserializer:Json_deserializers.reload_tables_response_of_yojson ~error_deserializer

  let request context (request : reload_tables_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reload_tables_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_message) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_message) ->
        Json_serializers.remove_tags_from_resource_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.RemoveTagsFromResource" ~service
      ~output_deserializer:Json_deserializers.remove_tags_from_resource_response_of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module RunFleetAdvisorLsaAnalysis = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AmazonDMSv20160101.RunFleetAdvisorLsaAnalysis" ~service
      ~output_deserializer:Json_deserializers.run_fleet_advisor_lsa_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataMigration = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidOperationFault _ -> "com.amazonaws.databasemigrationservice#InvalidOperationFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidOperationFault" ->
          `InvalidOperationFault (Json_deserializers.invalid_operation_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_data_migration_message) -> [])
      ~input_serializer:(fun (request : start_data_migration_message) ->
        Json_serializers.start_data_migration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartDataMigration" ~service
      ~output_deserializer:Json_deserializers.start_data_migration_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartExtensionPackAssociation = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_extension_pack_association_message) -> [])
      ~input_serializer:(fun (request : start_extension_pack_association_message) ->
        Json_serializers.start_extension_pack_association_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartExtensionPackAssociation" ~service
      ~output_deserializer:Json_deserializers.start_extension_pack_association_response_of_yojson
      ~error_deserializer

  let request context (request : start_extension_pack_association_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_extension_pack_association_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelAssessment = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_assessment_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_assessment_message) ->
        Json_serializers.start_metadata_model_assessment_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelAssessment" ~service
      ~output_deserializer:Json_deserializers.start_metadata_model_assessment_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_assessment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_assessment_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelConversion = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_conversion_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_conversion_message) ->
        Json_serializers.start_metadata_model_conversion_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelConversion" ~service
      ~output_deserializer:Json_deserializers.start_metadata_model_conversion_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_conversion_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_conversion_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelCreation = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_creation_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_creation_message) ->
        Json_serializers.start_metadata_model_creation_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelCreation" ~service
      ~output_deserializer:Json_deserializers.start_metadata_model_creation_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_creation_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_creation_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelExportAsScript = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_export_as_script_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_export_as_script_message) ->
        Json_serializers.start_metadata_model_export_as_script_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelExportAsScript" ~service
      ~output_deserializer:
        Json_deserializers.start_metadata_model_export_as_script_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_export_as_script_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_export_as_script_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelExportToTarget = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_export_to_target_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_export_to_target_message) ->
        Json_serializers.start_metadata_model_export_to_target_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelExportToTarget" ~service
      ~output_deserializer:
        Json_deserializers.start_metadata_model_export_to_target_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_export_to_target_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_export_to_target_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetadataModelImport = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_metadata_model_import_message) -> [])
      ~input_serializer:(fun (request : start_metadata_model_import_message) ->
        Json_serializers.start_metadata_model_import_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartMetadataModelImport" ~service
      ~output_deserializer:Json_deserializers.start_metadata_model_import_response_of_yojson
      ~error_deserializer

  let request context (request : start_metadata_model_import_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metadata_model_import_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartRecommendations = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_recommendations_request) -> [])
      ~input_serializer:(fun (request : start_recommendations_request) ->
        Json_serializers.start_recommendations_request_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartRecommendations" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartReplication = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_replication_message) -> [])
      ~input_serializer:(fun (request : start_replication_message) ->
        Json_serializers.start_replication_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartReplication" ~service
      ~output_deserializer:Json_deserializers.start_replication_response_of_yojson
      ~error_deserializer

  let request context (request : start_replication_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_replication_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartReplicationTask = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_replication_task_message) -> [])
      ~input_serializer:(fun (request : start_replication_task_message) ->
        Json_serializers.start_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartReplicationTask" ~service
      ~output_deserializer:Json_deserializers.start_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartReplicationTaskAssessment = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_replication_task_assessment_message) -> [])
      ~input_serializer:(fun (request : start_replication_task_assessment_message) ->
        Json_serializers.start_replication_task_assessment_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartReplicationTaskAssessment" ~service
      ~output_deserializer:Json_deserializers.start_replication_task_assessment_response_of_yojson
      ~error_deserializer

  let request context (request : start_replication_task_assessment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_replication_task_assessment_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartReplicationTaskAssessmentRun = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSAccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#KMSAccessDeniedFault"
    | `KMSDisabledFault _ -> "com.amazonaws.databasemigrationservice#KMSDisabledFault"
    | `KMSFault _ -> "com.amazonaws.databasemigrationservice#KMSFault"
    | `KMSInvalidStateFault _ -> "com.amazonaws.databasemigrationservice#KMSInvalidStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `KMSNotFoundFault _ -> "com.amazonaws.databasemigrationservice#KMSNotFoundFault"
    | `ResourceAlreadyExistsFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceAlreadyExistsFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `S3AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#S3AccessDeniedFault"
    | `S3ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#S3ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSAccessDeniedFault" ->
          `KMSAccessDeniedFault (Json_deserializers.kms_access_denied_fault_of_yojson tree path)
      | _, "KMSDisabledFault" ->
          `KMSDisabledFault (Json_deserializers.kms_disabled_fault_of_yojson tree path)
      | _, "KMSFault" -> `KMSFault (Json_deserializers.kms_fault_of_yojson tree path)
      | _, "KMSInvalidStateFault" ->
          `KMSInvalidStateFault (Json_deserializers.kms_invalid_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "KMSNotFoundFault" ->
          `KMSNotFoundFault (Json_deserializers.kms_not_found_fault_of_yojson tree path)
      | _, "ResourceAlreadyExistsFault" ->
          `ResourceAlreadyExistsFault
            (Json_deserializers.resource_already_exists_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "S3AccessDeniedFault" ->
          `S3AccessDeniedFault (Json_deserializers.s3_access_denied_fault_of_yojson tree path)
      | _, "S3ResourceNotFoundFault" ->
          `S3ResourceNotFoundFault
            (Json_deserializers.s3_resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_replication_task_assessment_run_message) -> [])
      ~input_serializer:(fun (request : start_replication_task_assessment_run_message) ->
        Json_serializers.start_replication_task_assessment_run_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StartReplicationTaskAssessmentRun" ~service
      ~output_deserializer:
        Json_deserializers.start_replication_task_assessment_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_replication_task_assessment_run_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopDataMigration = struct
  let error_to_string = function
    | `FailedDependencyFault _ -> "com.amazonaws.databasemigrationservice#FailedDependencyFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "FailedDependencyFault" ->
          `FailedDependencyFault (Json_deserializers.failed_dependency_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_data_migration_message) -> [])
      ~input_serializer:(fun (request : stop_data_migration_message) ->
        Json_serializers.stop_data_migration_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StopDataMigration" ~service
      ~output_deserializer:Json_deserializers.stop_data_migration_response_of_yojson
      ~error_deserializer

  let request context (request : stop_data_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_data_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopReplication = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_replication_message) -> [])
      ~input_serializer:(fun (request : stop_replication_message) ->
        Json_serializers.stop_replication_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StopReplication" ~service
      ~output_deserializer:Json_deserializers.stop_replication_response_of_yojson
      ~error_deserializer

  let request context (request : stop_replication_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_replication_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopReplicationTask = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_replication_task_message) -> [])
      ~input_serializer:(fun (request : stop_replication_task_message) ->
        Json_serializers.stop_replication_task_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.StopReplicationTask" ~service
      ~output_deserializer:Json_deserializers.stop_replication_task_response_of_yojson
      ~error_deserializer

  let request context (request : stop_replication_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_replication_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module TestConnection = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | `KMSKeyNotAccessibleFault _ ->
        "com.amazonaws.databasemigrationservice#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.databasemigrationservice#ResourceNotFoundFault"
    | `ResourceQuotaExceededFault _ ->
        "com.amazonaws.databasemigrationservice#ResourceQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceNotFoundFault" ->
          `ResourceNotFoundFault (Json_deserializers.resource_not_found_fault_of_yojson tree path)
      | _, "ResourceQuotaExceededFault" ->
          `ResourceQuotaExceededFault
            (Json_deserializers.resource_quota_exceeded_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_connection_message) -> [])
      ~input_serializer:(fun (request : test_connection_message) ->
        Json_serializers.test_connection_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.TestConnection" ~service
      ~output_deserializer:Json_deserializers.test_connection_response_of_yojson ~error_deserializer

  let request context (request : test_connection_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_connection_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSubscriptionsToEventBridge = struct
  let error_to_string = function
    | `AccessDeniedFault _ -> "com.amazonaws.databasemigrationservice#AccessDeniedFault"
    | `InvalidResourceStateFault _ ->
        "com.amazonaws.databasemigrationservice#InvalidResourceStateFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedFault" ->
          `AccessDeniedFault (Json_deserializers.access_denied_fault_of_yojson tree path)
      | _, "InvalidResourceStateFault" ->
          `InvalidResourceStateFault
            (Json_deserializers.invalid_resource_state_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_subscriptions_to_event_bridge_message) -> [])
      ~input_serializer:(fun (request : update_subscriptions_to_event_bridge_message) ->
        Json_serializers.update_subscriptions_to_event_bridge_message_to_yojson request)
      ~shape_name:"AmazonDMSv20160101.UpdateSubscriptionsToEventBridge" ~service
      ~output_deserializer:
        Json_deserializers.update_subscriptions_to_event_bridge_response_of_yojson
      ~error_deserializer

  let request context (request : update_subscriptions_to_event_bridge_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_subscriptions_to_event_bridge_message) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_connections_response (x : describe_connections_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Connections",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_connection_list v) x.connections
        );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_connection_list (x : connection_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_connection v) x)

  and jmespath_of_connection (x : connection) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicationInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_identifier );
        ( "EndpointIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.endpoint_identifier );
        ( "LastFailureMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_failure_message );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "EndpointArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_arn
        );
        ( "ReplicationInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_arn );
      ]

  and jmespath_of_describe_endpoints_response (x : describe_endpoints_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Endpoints",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint_list v) x.endpoints );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_endpoint_list (x : endpoint_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_endpoint v) x)

  and jmespath_of_endpoint (x : endpoint) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LakehouseSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lakehouse_settings v)
            x.lakehouse_settings );
        ( "TimestreamSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_timestream_settings v)
            x.timestream_settings );
        ( "GcpMySQLSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_gcp_my_sql_settings v)
            x.gcp_my_sql_settings );
        ( "RedisSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_redis_settings v)
            x.redis_settings );
        ( "DocDbSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_doc_db_settings v)
            x.doc_db_settings );
        ( "IBMDb2Settings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ibm_db2_settings v)
            x.ibm_db2_settings );
        ( "MicrosoftSQLServerSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_microsoft_sql_server_settings v)
            x.microsoft_sql_server_settings );
        ( "SybaseSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sybase_settings v)
            x.sybase_settings );
        ( "OracleSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_oracle_settings v)
            x.oracle_settings );
        ( "MySQLSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_my_sql_settings v)
            x.my_sql_settings );
        ( "PostgreSQLSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_postgre_sql_settings v)
            x.postgre_sql_settings );
        ( "RedshiftSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_redshift_settings v)
            x.redshift_settings );
        ( "NeptuneSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_neptune_settings v)
            x.neptune_settings );
        ( "ElasticsearchSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_elasticsearch_settings v)
            x.elasticsearch_settings );
        ( "KafkaSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kafka_settings v)
            x.kafka_settings );
        ( "KinesisSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kinesis_settings v)
            x.kinesis_settings );
        ( "MongoDbSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_mongo_db_settings v)
            x.mongo_db_settings );
        ( "DmsTransferSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_dms_transfer_settings v)
            x.dms_transfer_settings );
        ( "S3Settings",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_s3_settings v) x.s3_settings );
        ( "DynamoDbSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_dynamo_db_settings v)
            x.dynamo_db_settings );
        ( "IsReadOnly",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.is_read_only );
        ( "ExternalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "ExternalTableDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.external_table_definition );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
        ( "SslMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_dms_ssl_mode_value v) x.ssl_mode
        );
        ( "CertificateArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.certificate_arn );
        ( "EndpointArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_arn
        );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "ExtraConnectionAttributes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.extra_connection_attributes );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "EngineDisplayName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.engine_display_name );
        ( "EngineName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_name );
        ( "EndpointType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_endpoint_type_value v)
            x.endpoint_type );
        ( "EndpointIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.endpoint_identifier );
      ]

  and jmespath_of_lakehouse_settings (x : lakehouse_settings) =
    Smaws_Lib.Jmespath.Object [ ("Arn", Smaws_Lib.Jmespath.String x.arn) ]

  and jmespath_of_timestream_settings (x : timestream_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EnableMagneticStoreWrites",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_magnetic_store_writes );
        ( "CdcInsertsAndUpdates",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.cdc_inserts_and_updates );
        ("MagneticDuration", Smaws_Lib.Waiter.Convert.of_int x.magnetic_duration);
        ("MemoryDuration", Smaws_Lib.Waiter.Convert.of_int x.memory_duration);
        ("DatabaseName", Smaws_Lib.Jmespath.String x.database_name);
      ]

  and jmespath_of_gcp_my_sql_settings (x : gcp_my_sql_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "ServerTimezone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.server_timezone );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "ParallelLoadThreads",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.parallel_load_threads );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "TargetDbType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_db_type v)
            x.target_db_type );
        ( "EventsPollInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.events_poll_interval );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "CleanSourceMetadataOnMismatch",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.clean_source_metadata_on_mismatch );
        ( "AfterConnectScript",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.after_connect_script );
      ]

  and jmespath_of_target_db_type (x : target_db_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MULTIPLE_DATABASES -> "multiple-databases"
      | SPECIFIC_DATABASE -> "specific-database"
      | Unknown_value v -> v)

  and jmespath_of_redis_settings (x : redis_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SslCaCertificateArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ssl_ca_certificate_arn );
        ( "AuthPassword",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.auth_password
        );
        ( "AuthUserName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.auth_user_name
        );
        ( "AuthType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_redis_auth_type_value v)
            x.auth_type );
        ( "SslSecurityProtocol",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ssl_security_protocol_value v)
            x.ssl_security_protocol );
        ("Port", Smaws_Lib.Waiter.Convert.of_int x.port);
        ("ServerName", Smaws_Lib.Jmespath.String x.server_name);
      ]

  and jmespath_of_redis_auth_type_value (x : redis_auth_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AUTH_TOKEN -> "auth-token"
      | AUTH_ROLE -> "auth-role"
      | NONE -> "none"
      | Unknown_value v -> v)

  and jmespath_of_ssl_security_protocol_value (x : ssl_security_protocol_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SSL_ENCRYPTION -> "ssl-encryption"
      | PLAINTEXT -> "plaintext"
      | Unknown_value v -> v)

  and jmespath_of_doc_db_settings (x : doc_db_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicateShardCollections",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.replicate_shard_collections );
        ( "UseUpdateLookUp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_update_look_up );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "DocsToInvestigate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.docs_to_investigate );
        ( "ExtractDocId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.extract_doc_id
        );
        ( "NestingLevel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_nesting_level_value v)
            x.nesting_level );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
      ]

  and jmespath_of_nesting_level_value (x : nesting_level_value) =
    Smaws_Lib.Jmespath.String (match x with ONE -> "one" | NONE -> "none" | Unknown_value v -> v)

  and jmespath_of_ibm_db2_settings (x : ibm_db2_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KeepCsvFiles",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.keep_csv_files
        );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "WriteBufferSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.write_buffer_size );
        ( "LoadTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.load_timeout );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "MaxKBytesPerRead",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_k_bytes_per_read );
        ( "CurrentLsn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.current_lsn );
        ( "SetDataCaptureChanges",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.set_data_capture_changes );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
      ]

  and jmespath_of_microsoft_sql_server_settings (x : microsoft_sql_server_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AuthenticationMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sql_server_authentication_method v)
            x.authentication_method );
        ( "ForceLobLookup",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.force_lob_lookup
        );
        ( "TlogAccessMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_tlog_access_mode v)
            x.tlog_access_mode );
        ( "TrimSpaceInChar",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.trim_space_in_char );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "UseThirdPartyBackupDevice",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_third_party_backup_device );
        ( "UseBcpFullLoad",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_bcp_full_load );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "SafeguardPolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_safeguard_policy v)
            x.safeguard_policy );
        ( "ReadBackupOnly",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.read_backup_only
        );
        ( "QuerySingleAlwaysOnNode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.query_single_always_on_node );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "ControlTablesFileGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.control_tables_file_group );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "BcpPacketSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.bcp_packet_size );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
      ]

  and jmespath_of_sql_server_authentication_method (x : sql_server_authentication_method) =
    Smaws_Lib.Jmespath.String
      (match x with Kerberos -> "kerberos" | Password -> "password" | Unknown_value v -> v)

  and jmespath_of_tlog_access_mode (x : tlog_access_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TlogOnly -> "TlogOnly"
      | PreferTlog -> "PreferTlog"
      | PreferBackup -> "PreferBackup"
      | BackupOnly -> "BackupOnly"
      | Unknown_value v -> v)

  and jmespath_of_safeguard_policy (x : safeguard_policy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SHARED_AUTOMATIC_TRUNCATION -> "shared-automatic-truncation"
      | EXCLUSIVE_AUTOMATIC_TRUNCATION -> "exclusive-automatic-truncation"
      | RELY_ON_SQL_SERVER_REPLICATION_AGENT -> "rely-on-sql-server-replication-agent"
      | Unknown_value v -> v)

  and jmespath_of_sybase_settings (x : sybase_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
      ]

  and jmespath_of_oracle_settings (x : oracle_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AuthenticationMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_oracle_authentication_method v)
            x.authentication_method );
        ( "OpenTransactionWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.open_transaction_window );
        ( "ConvertTimestampWithZoneToUTC",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.convert_timestamp_with_zone_to_ut_c );
        ( "TrimSpaceInChar",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.trim_space_in_char );
        ( "SecretsManagerOracleAsmSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_oracle_asm_secret_id );
        ( "SecretsManagerOracleAsmAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_oracle_asm_access_role_arn );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "UseLogminerReader",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_logminer_reader );
        ( "UseDirectPathFullLoad",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_direct_path_full_load );
        ( "UseBFile",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.use_b_file );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "StandbyDelayTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.standby_delay_time );
        ( "SpatialDataOptionToGeoJsonFunctionName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.spatial_data_option_to_geo_json_function_name );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "SecurityDbEncryptionName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.security_db_encryption_name );
        ( "SecurityDbEncryption",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.security_db_encryption );
        ( "RetryInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.retry_interval );
        ( "ReadTableSpaceName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.read_table_space_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "NumberDatatypeScale",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.number_datatype_scale );
        ( "FailTasksOnLobTruncation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.fail_tasks_on_lob_truncation );
        ( "DirectPathParallelLoad",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.direct_path_parallel_load );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "CharLengthSemantics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_char_length_semantics v)
            x.char_length_semantics );
        ( "AsmUser",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.asm_user );
        ( "AsmServer",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.asm_server );
        ( "AsmPassword",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.asm_password
        );
        ( "ArchivedLogsOnly",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.archived_logs_only );
        ( "DirectPathNoLog",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.direct_path_no_log );
        ( "EnableHomogenousTablespace",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_homogenous_tablespace );
        ( "ReplacePathPrefix",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.replace_path_prefix );
        ( "UsePathPrefix",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.use_path_prefix );
        ( "OraclePathPrefix",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.oracle_path_prefix );
        ( "UseAlternateFolderForOnline",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_alternate_folder_for_online );
        ( "AccessAlternateDirectly",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.access_alternate_directly );
        ( "ReadAheadBlocks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.read_ahead_blocks );
        ( "ParallelAsmReadThreads",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.parallel_asm_read_threads );
        ( "AllowSelectNestedTables",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.allow_select_nested_tables );
        ( "ExtraArchivedLogDestIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_integer_list v)
            x.extra_archived_log_dest_ids );
        ( "AdditionalArchivedLogDestId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.additional_archived_log_dest_id );
        ( "ArchivedLogDestId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.archived_log_dest_id );
        ( "AddSupplementalLogging",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.add_supplemental_logging );
      ]

  and jmespath_of_oracle_authentication_method (x : oracle_authentication_method) =
    Smaws_Lib.Jmespath.String
      (match x with Kerberos -> "kerberos" | Password -> "password" | Unknown_value v -> v)

  and jmespath_of_char_length_semantics (x : char_length_semantics) =
    Smaws_Lib.Jmespath.String
      (match x with BYTE -> "byte" | CHAR -> "char" | DEFAULT -> "default" | Unknown_value v -> v)

  and jmespath_of_integer_list (x : integer_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x)

  and jmespath_of_my_sql_settings (x : my_sql_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AuthenticationMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_my_sql_authentication_method v)
            x.authentication_method );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
        ( "ExecuteTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.execute_timeout );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "ServerTimezone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.server_timezone );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "ParallelLoadThreads",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.parallel_load_threads );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "TargetDbType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_db_type v)
            x.target_db_type );
        ( "EventsPollInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.events_poll_interval );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "CleanSourceMetadataOnMismatch",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.clean_source_metadata_on_mismatch );
        ( "AfterConnectScript",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.after_connect_script );
      ]

  and jmespath_of_my_sql_authentication_method (x : my_sql_authentication_method) =
    Smaws_Lib.Jmespath.String
      (match x with IAM -> "iam" | Password -> "password" | Unknown_value v -> v)

  and jmespath_of_postgre_sql_settings (x : postgre_sql_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AuthenticationMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_postgre_sql_authentication_method v)
            x.authentication_method );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
        ( "DisableUnicodeSourceFilter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.disable_unicode_source_filter );
        ( "BabelfishDatabaseName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.babelfish_database_name );
        ( "DatabaseMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_database_mode v) x.database_mode
        );
        ( "MapLongVarcharAs",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_long_varchar_mapping_type v)
            x.map_long_varchar_as );
        ( "MapJsonbAsClob",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.map_jsonb_as_clob );
        ( "MapBooleanAsBoolean",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.map_boolean_as_boolean );
        ( "TrimSpaceInChar",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.trim_space_in_char );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "PluginName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_plugin_name_value v)
            x.plugin_name );
        ( "SlotName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.slot_name );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "HeartbeatFrequency",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.heartbeat_frequency );
        ( "HeartbeatSchema",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.heartbeat_schema );
        ( "HeartbeatEnable",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.heartbeat_enable
        );
        ( "FailTasksOnLobTruncation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.fail_tasks_on_lob_truncation );
        ( "ExecuteTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.execute_timeout );
        ( "DdlArtifactsSchema",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ddl_artifacts_schema );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "CaptureDdls",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.capture_ddls );
        ( "AfterConnectScript",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.after_connect_script );
      ]

  and jmespath_of_postgre_sql_authentication_method (x : postgre_sql_authentication_method) =
    Smaws_Lib.Jmespath.String
      (match x with IAM -> "iam" | Password -> "password" | Unknown_value v -> v)

  and jmespath_of_database_mode (x : database_mode) =
    Smaws_Lib.Jmespath.String
      (match x with BABELFISH -> "babelfish" | DEFAULT -> "default" | Unknown_value v -> v)

  and jmespath_of_long_varchar_mapping_type (x : long_varchar_mapping_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NCLOB -> "nclob"
      | CLOB -> "clob"
      | WSTRING -> "wstring"
      | Unknown_value v -> v)

  and jmespath_of_plugin_name_value (x : plugin_name_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PGLOGICAL -> "pglogical"
      | TEST_DECODING -> "test-decoding"
      | NO_PREFERENCE -> "no-preference"
      | Unknown_value v -> v)

  and jmespath_of_redshift_settings (x : redshift_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MapBooleanAsBoolean",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.map_boolean_as_boolean );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "WriteBufferSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.write_buffer_size );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
        ( "TruncateColumns",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.truncate_columns
        );
        ( "TrimBlanks",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.trim_blanks );
        ( "TimeFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.time_format );
        ( "ServerSideEncryptionKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.server_side_encryption_kms_key_id );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "ReplaceChars",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.replace_chars
        );
        ( "ReplaceInvalidChars",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replace_invalid_chars );
        ( "RemoveQuotes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.remove_quotes );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "LoadTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.load_timeout );
        ( "FileTransferUploadStreams",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.file_transfer_upload_streams );
        ( "ExplicitIds",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.explicit_ids );
        ( "EncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_encryption_mode_value v)
            x.encryption_mode );
        ( "EmptyAsNull",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.empty_as_null );
        ( "DateFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.date_format );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "ConnectionTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.connection_timeout );
        ( "CompUpdate",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.comp_update );
        ( "CaseSensitiveNames",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.case_sensitive_names );
        ( "BucketName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_name );
        ( "BucketFolder",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_folder
        );
        ( "AfterConnectScript",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.after_connect_script );
        ( "AcceptAnyDate",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.accept_any_date
        );
      ]

  and jmespath_of_encryption_mode_value (x : encryption_mode_value) =
    Smaws_Lib.Jmespath.String
      (match x with SSE_KMS -> "sse-kms" | SSE_S3 -> "sse-s3" | Unknown_value v -> v)

  and jmespath_of_neptune_settings (x : neptune_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IamAuthEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.iam_auth_enabled
        );
        ( "MaxRetryCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_retry_count );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "ErrorRetryDuration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.error_retry_duration );
        ("S3BucketFolder", Smaws_Lib.Jmespath.String x.s3_bucket_folder);
        ("S3BucketName", Smaws_Lib.Jmespath.String x.s3_bucket_name);
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
      ]

  and jmespath_of_elasticsearch_settings (x : elasticsearch_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UseNewMappingType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_new_mapping_type );
        ( "ErrorRetryDuration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.error_retry_duration );
        ( "FullLoadErrorPercentage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.full_load_error_percentage );
        ("EndpointUri", Smaws_Lib.Jmespath.String x.endpoint_uri);
        ("ServiceAccessRoleArn", Smaws_Lib.Jmespath.String x.service_access_role_arn);
      ]

  and jmespath_of_kafka_settings (x : kafka_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UseLargeIntegerValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_large_integer_value );
        ( "SslEndpointIdentificationAlgorithm",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kafka_ssl_endpoint_identification_algorithm v)
            x.ssl_endpoint_identification_algorithm );
        ( "SaslMechanism",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kafka_sasl_mechanism v)
            x.sasl_mechanism );
        ( "NoHexPrefix",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.no_hex_prefix );
        ( "SaslPassword",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.sasl_password
        );
        ( "SaslUsername",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.sasl_username
        );
        ( "SslCaCertificateArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ssl_ca_certificate_arn );
        ( "SslClientKeyPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ssl_client_key_password );
        ( "SslClientKeyArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ssl_client_key_arn );
        ( "SslClientCertificateArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ssl_client_certificate_arn );
        ( "SecurityProtocol",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kafka_security_protocol v)
            x.security_protocol );
        ( "IncludeNullAndEmpty",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_null_and_empty );
        ( "MessageMaxBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.message_max_bytes );
        ( "IncludeControlDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_control_details );
        ( "IncludeTableAlterOperations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_table_alter_operations );
        ( "PartitionIncludeSchemaTable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.partition_include_schema_table );
        ( "IncludePartitionValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_partition_value );
        ( "IncludeTransactionDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_transaction_details );
        ( "MessageFormat",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_message_format_value v)
            x.message_format );
        ("Topic", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.topic);
        ( "Broker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.broker );
      ]

  and jmespath_of_kafka_ssl_endpoint_identification_algorithm
      (x : kafka_ssl_endpoint_identification_algorithm) =
    Smaws_Lib.Jmespath.String
      (match x with HTTPS -> "https" | NONE -> "none" | Unknown_value v -> v)

  and jmespath_of_kafka_sasl_mechanism (x : kafka_sasl_mechanism) =
    Smaws_Lib.Jmespath.String
      (match x with PLAIN -> "plain" | SCRAM_SHA_512 -> "scram-sha-512" | Unknown_value v -> v)

  and jmespath_of_kafka_security_protocol (x : kafka_security_protocol) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SASL_SSL -> "sasl-ssl"
      | SSL_ENCRYPTION -> "ssl-encryption"
      | SSL_AUTHENTICATION -> "ssl-authentication"
      | PLAINTEXT -> "plaintext"
      | Unknown_value v -> v)

  and jmespath_of_message_format_value (x : message_format_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | JSON_UNFORMATTED -> "json-unformatted"
      | JSON -> "json"
      | Unknown_value v -> v)

  and jmespath_of_kinesis_settings (x : kinesis_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UseLargeIntegerValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_large_integer_value );
        ( "NoHexPrefix",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.no_hex_prefix );
        ( "IncludeNullAndEmpty",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_null_and_empty );
        ( "IncludeControlDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_control_details );
        ( "IncludeTableAlterOperations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_table_alter_operations );
        ( "PartitionIncludeSchemaTable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.partition_include_schema_table );
        ( "IncludePartitionValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_partition_value );
        ( "IncludeTransactionDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_transaction_details );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
        ( "MessageFormat",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_message_format_value v)
            x.message_format );
        ( "StreamArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stream_arn );
      ]

  and jmespath_of_mongo_db_settings (x : mongo_db_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicateShardCollections",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.replicate_shard_collections );
        ( "UseUpdateLookUp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_update_look_up );
        ( "SecretsManagerSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_secret_id );
        ( "SecretsManagerAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secrets_manager_access_role_arn );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "AuthSource",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.auth_source );
        ( "DocsToInvestigate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.docs_to_investigate );
        ( "ExtractDocId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.extract_doc_id
        );
        ( "NestingLevel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_nesting_level_value v)
            x.nesting_level );
        ( "AuthMechanism",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auth_mechanism_value v)
            x.auth_mechanism );
        ( "AuthType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_auth_type_value v) x.auth_type );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "ServerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.server_name );
        ( "Password",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.password );
        ( "Username",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.username );
      ]

  and jmespath_of_auth_mechanism_value (x : auth_mechanism_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SCRAM_SHA_1 -> "scram_sha_1"
      | MONGODB_CR -> "mongodb_cr"
      | DEFAULT -> "default"
      | Unknown_value v -> v)

  and jmespath_of_auth_type_value (x : auth_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with PASSWORD -> "password" | NO -> "no" | Unknown_value v -> v)

  and jmespath_of_dms_transfer_settings (x : dms_transfer_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "BucketName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_name );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
      ]

  and jmespath_of_s3_settings (x : s3_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "GlueCatalogGeneration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.glue_catalog_generation );
        ( "ExpectedBucketOwner",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.expected_bucket_owner );
        ( "AddTrailingPaddingCharacter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.add_trailing_padding_character );
        ( "DatePartitionTimezone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.date_partition_timezone );
        ( "Rfc4180",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.rfc4180 );
        ( "MaxFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_file_size );
        ( "IgnoreHeaderRows",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.ignore_header_rows );
        ( "CsvNullValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.csv_null_value
        );
        ( "CdcMinFileSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.cdc_min_file_size );
        ( "CdcMaxBatchInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.cdc_max_batch_interval );
        ( "AddColumnName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.add_column_name
        );
        ( "CannedAclForObjects",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_canned_acl_for_objects_value v)
            x.canned_acl_for_objects );
        ( "UseTaskStartTimeForFullLoadTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_task_start_time_for_full_load_timestamp );
        ( "CdcPath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cdc_path );
        ( "PreserveTransactions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.preserve_transactions );
        ( "CsvNoSupValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.csv_no_sup_value );
        ( "UseCsvNoSupValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_csv_no_sup_value );
        ( "DatePartitionDelimiter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_date_partition_delimiter_value v)
            x.date_partition_delimiter );
        ( "DatePartitionSequence",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_date_partition_sequence_value v)
            x.date_partition_sequence );
        ( "DatePartitionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.date_partition_enabled );
        ( "CdcInsertsAndUpdates",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.cdc_inserts_and_updates );
        ( "ParquetTimestampInMillisecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.parquet_timestamp_in_millisecond );
        ( "TimestampColumnName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.timestamp_column_name );
        ( "CdcInsertsOnly",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.cdc_inserts_only
        );
        ( "IncludeOpForFullLoad",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_op_for_full_load );
        ( "EnableStatistics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_statistics );
        ( "ParquetVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_parquet_version_value v)
            x.parquet_version );
        ( "DataPageSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.data_page_size );
        ( "RowGroupLength",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.row_group_length );
        ( "DictPageSizeLimit",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.dict_page_size_limit );
        ( "EncodingType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_encoding_type_value v)
            x.encoding_type );
        ( "DataFormat",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_data_format_value v)
            x.data_format );
        ( "ServerSideEncryptionKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.server_side_encryption_kms_key_id );
        ( "EncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_encryption_mode_value v)
            x.encryption_mode );
        ( "CompressionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_compression_type_value v)
            x.compression_type );
        ( "BucketName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_name );
        ( "BucketFolder",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_folder
        );
        ( "CsvDelimiter",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.csv_delimiter
        );
        ( "CsvRowDelimiter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.csv_row_delimiter );
        ( "ExternalTableDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.external_table_definition );
        ( "ServiceAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_role_arn );
      ]

  and jmespath_of_canned_acl_for_objects_value (x : canned_acl_for_objects_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | BUCKET_OWNER_FULL_CONTROL -> "bucket-owner-full-control"
      | BUCKET_OWNER_READ -> "bucket-owner-read"
      | AWS_EXEC_READ -> "aws-exec-read"
      | AUTHENTICATED_READ -> "authenticated-read"
      | PUBLIC_READ_WRITE -> "public-read-write"
      | PUBLIC_READ -> "public-read"
      | PRIVATE -> "private"
      | NONE -> "none"
      | Unknown_value v -> v)

  and jmespath_of_date_partition_delimiter_value (x : date_partition_delimiter_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NONE -> "NONE"
      | DASH -> "DASH"
      | UNDERSCORE -> "UNDERSCORE"
      | SLASH -> "SLASH"
      | Unknown_value v -> v)

  and jmespath_of_date_partition_sequence_value (x : date_partition_sequence_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DDMMYYYY -> "DDMMYYYY"
      | MMYYYYDD -> "MMYYYYDD"
      | YYYYMM -> "YYYYMM"
      | YYYYMMDDHH -> "YYYYMMDDHH"
      | YYYYMMDD -> "YYYYMMDD"
      | Unknown_value v -> v)

  and jmespath_of_parquet_version_value (x : parquet_version_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PARQUET_2_0 -> "parquet-2-0"
      | PARQUET_1_0 -> "parquet-1-0"
      | Unknown_value v -> v)

  and jmespath_of_encoding_type_value (x : encoding_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | RLE_DICTIONARY -> "rle-dictionary"
      | PLAIN_DICTIONARY -> "plain-dictionary"
      | PLAIN -> "plain"
      | Unknown_value v -> v)

  and jmespath_of_data_format_value (x : data_format_value) =
    Smaws_Lib.Jmespath.String
      (match x with PARQUET -> "parquet" | CSV -> "csv" | Unknown_value v -> v)

  and jmespath_of_compression_type_value (x : compression_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with GZIP -> "gzip" | NONE -> "none" | Unknown_value v -> v)

  and jmespath_of_dynamo_db_settings (x : dynamo_db_settings) =
    Smaws_Lib.Jmespath.Object
      [ ("ServiceAccessRoleArn", Smaws_Lib.Jmespath.String x.service_access_role_arn) ]

  and jmespath_of_dms_ssl_mode_value (x : dms_ssl_mode_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | VERIFY_FULL -> "verify-full"
      | VERIFY_CA -> "verify-ca"
      | REQUIRE -> "require"
      | NONE -> "none"
      | Unknown_value v -> v)

  and jmespath_of_replication_endpoint_type_value (x : replication_endpoint_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with TARGET -> "target" | SOURCE -> "source" | Unknown_value v -> v)

  and jmespath_of_describe_extension_pack_associations_response
      (x : describe_extension_pack_associations_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_schema_conversion_request_list (x : schema_conversion_request_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_schema_conversion_request v) x)

  and jmespath_of_schema_conversion_request (x : schema_conversion_request) =
    Smaws_Lib.Jmespath.Object
      [
        ("Progress", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_progress v) x.progress);
        ( "ExportSqlDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_export_sql_details v)
            x.export_sql_details );
        ("Error", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_error_details v) x.error);
        ( "MigrationProjectArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.migration_project_arn );
        ( "RequestIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.request_identifier );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
      ]

  and jmespath_of_progress (x : progress) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ProcessedObject",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_processed_object v)
            x.processed_object );
        ( "ProgressStep",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.progress_step
        );
        ( "TotalObjects",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_objects );
        ( "ProgressPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.progress_percent );
      ]

  and jmespath_of_processed_object (x : processed_object) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndpointType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_type
        );
        ("Type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_export_sql_details (x : export_sql_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ObjectURL",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.object_ur_l );
        ( "S3ObjectKey",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_object_key
        );
      ]

  and jmespath_of_error_details (x : error_details) =
    match x with
    | DefaultErrorDetails v ->
        Smaws_Lib.Jmespath.Object [ ("defaultErrorDetails", jmespath_of_default_error_details v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_default_error_details (x : default_error_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
      ]

  and jmespath_of_describe_metadata_model_assessments_response
      (x : describe_metadata_model_assessments_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_metadata_model_conversions_response
      (x : describe_metadata_model_conversions_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_metadata_model_creations_response
      (x : describe_metadata_model_creations_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_metadata_model_exports_as_script_response
      (x : describe_metadata_model_exports_as_script_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_metadata_model_exports_to_target_response
      (x : describe_metadata_model_exports_to_target_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_metadata_model_imports_response
      (x : describe_metadata_model_imports_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Requests",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_schema_conversion_request_list v)
            x.requests );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_describe_replication_instances_response
      (x : describe_replication_instances_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicationInstances",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_instance_list v)
            x.replication_instances );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_replication_instance_list (x : replication_instance_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_replication_instance v) x)

  and jmespath_of_replication_instance (x : replication_instance) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KerberosAuthenticationSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kerberos_authentication_settings v)
            x.kerberos_authentication_settings );
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.network_type
        );
        ( "DnsNameServers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.dns_name_servers );
        ( "FreeUntil",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.free_until );
        ( "SecondaryAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secondary_availability_zone );
        ( "PubliclyAccessible",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.publicly_accessible );
        ( "ReplicationInstanceIpv6Addresses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_instance_ipv6_address_list v)
            x.replication_instance_ipv6_addresses );
        ( "ReplicationInstancePrivateIpAddresses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_instance_private_ip_address_list v)
            x.replication_instance_private_ip_addresses );
        ( "ReplicationInstancePublicIpAddresses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_instance_public_ip_address_list v)
            x.replication_instance_public_ip_addresses );
        ( "ReplicationInstancePrivateIpAddress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_private_ip_address );
        ( "ReplicationInstancePublicIpAddress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_public_ip_address );
        ( "ReplicationInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_arn );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_a_z );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_pending_modified_values v)
            x.pending_modified_values );
        ( "PreferredMaintenanceWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_maintenance_window );
        ( "ReplicationSubnetGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_subnet_group v)
            x.replication_subnet_group );
        ( "AvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone );
        ( "VpcSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vpc_security_group_membership_list v)
            x.vpc_security_groups );
        ( "InstanceCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.instance_create_time );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "ReplicationInstanceStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_status );
        ( "ReplicationInstanceClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_class );
        ( "ReplicationInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_identifier );
      ]

  and jmespath_of_kerberos_authentication_settings (x : kerberos_authentication_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Krb5FileContents",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.krb5_file_contents );
        ( "KeyCacheSecretIamArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.key_cache_secret_iam_arn );
        ( "KeyCacheSecretId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.key_cache_secret_id );
      ]

  and jmespath_of_replication_instance_ipv6_address_list
      (x : replication_instance_ipv6_address_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_replication_instance_private_ip_address_list
      (x : replication_instance_private_ip_address_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_replication_instance_public_ip_address_list
      (x : replication_instance_public_ip_address_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_replication_pending_modified_values (x : replication_pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.network_type
        );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_a_z );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "ReplicationInstanceClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_class );
      ]

  and jmespath_of_replication_subnet_group (x : replication_subnet_group) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IsReadOnly",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.is_read_only );
        ( "SupportedNetworkTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_string_list v)
            x.supported_network_types );
        ( "Subnets",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_subnet_list v) x.subnets );
        ( "SubnetGroupStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.subnet_group_status );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "ReplicationSubnetGroupDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_subnet_group_description );
        ( "ReplicationSubnetGroupIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_subnet_group_identifier );
      ]

  and jmespath_of_string_list (x : string_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_subnet_list (x : subnet_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_subnet v) x)

  and jmespath_of_subnet (x : subnet) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SubnetStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.subnet_status
        );
        ( "SubnetAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone v)
            x.subnet_availability_zone );
        ( "SubnetIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.subnet_identifier );
      ]

  and jmespath_of_availability_zone (x : availability_zone) =
    Smaws_Lib.Jmespath.Object
      [ ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name) ]

  and jmespath_of_vpc_security_group_membership_list (x : vpc_security_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_vpc_security_group_membership v) x)

  and jmespath_of_vpc_security_group_membership (x : vpc_security_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "VpcSecurityGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vpc_security_group_id );
      ]

  and jmespath_of_describe_replication_tasks_response (x : describe_replication_tasks_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicationTasks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_task_list v)
            x.replication_tasks );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_replication_task_list (x : replication_task_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_replication_task v) x)

  and jmespath_of_replication_task (x : replication_task) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TargetReplicationInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.target_replication_instance_arn );
        ( "TaskData",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_data );
        ( "ReplicationTaskStats",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_task_stats v)
            x.replication_task_stats );
        ( "ReplicationTaskArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_task_arn );
        ( "RecoveryCheckpoint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.recovery_checkpoint );
        ( "CdcStopPosition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cdc_stop_position );
        ( "CdcStartPosition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cdc_start_position );
        ( "ReplicationTaskStartDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.replication_task_start_date );
        ( "ReplicationTaskCreationDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.replication_task_creation_date );
        ( "StopReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stop_reason );
        ( "LastFailureMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.last_failure_message );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "ReplicationTaskSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_task_settings );
        ( "TableMappings",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_mappings
        );
        ( "MigrationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_migration_type_value v)
            x.migration_type );
        ( "ReplicationInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_instance_arn );
        ( "TargetEndpointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.target_endpoint_arn );
        ( "SourceEndpointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_endpoint_arn );
        ( "ReplicationTaskIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_task_identifier );
      ]

  and jmespath_of_replication_task_stats (x : replication_task_stats) =
    Smaws_Lib.Jmespath.Object
      [
        ( "FullLoadFinishDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.full_load_finish_date );
        ( "FullLoadStartDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.full_load_start_date );
        ( "StopDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.stop_date );
        ( "StartDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_date );
        ( "FreshStartDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.fresh_start_date );
        ( "TablesErrored",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.tables_errored );
        ( "TablesQueued",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.tables_queued );
        ( "TablesLoading",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.tables_loading );
        ( "TablesLoaded",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.tables_loaded );
        ( "ElapsedTimeMillis",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.elapsed_time_millis );
        ( "FullLoadProgressPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.full_load_progress_percent );
      ]

  and jmespath_of_migration_type_value (x : migration_type_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FULL_LOAD_AND_CDC -> "full-load-and-cdc"
      | CDC -> "cdc"
      | FULL_LOAD -> "full-load"
      | Unknown_value v -> v)

  let test_connection_succeeds =
    {
      Smaws_Lib.Waiter.name = "TestConnectionSucceeds";
      operation = DescribeConnections.operation;
      to_jmespath = jmespath_of_describe_connections_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Connections[].Status";
                  expected = "successful";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Connections[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_test_connection_succeeds context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait test_connection_succeeds input

  let endpoint_deleted =
    {
      Smaws_Lib.Waiter.name = "EndpointDeleted";
      operation = DescribeEndpoints.operation;
      to_jmespath = jmespath_of_describe_endpoints_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundFault";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Endpoints[].Status";
                  expected = "active";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Endpoints[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_endpoint_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait endpoint_deleted input

  let extension_pack_associated =
    {
      Smaws_Lib.Waiter.name = "ExtensionPackAssociated";
      operation = DescribeExtensionPackAssociations.operation;
      to_jmespath = jmespath_of_describe_extension_pack_associations_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_extension_pack_associated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait extension_pack_associated input

  let metadata_model_assessed =
    {
      Smaws_Lib.Waiter.name = "MetadataModelAssessed";
      operation = DescribeMetadataModelAssessments.operation;
      to_jmespath = jmespath_of_describe_metadata_model_assessments_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_assessed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_assessed input

  let metadata_model_conversion_cancelled =
    {
      Smaws_Lib.Waiter.name = "MetadataModelConversionCancelled";
      operation = DescribeMetadataModelConversions.operation;
      to_jmespath = jmespath_of_describe_metadata_model_conversions_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "CANCELED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_conversion_cancelled context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_conversion_cancelled input

  let metadata_model_converted =
    {
      Smaws_Lib.Waiter.name = "MetadataModelConverted";
      operation = DescribeMetadataModelConversions.operation;
      to_jmespath = jmespath_of_describe_metadata_model_conversions_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_converted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_converted input

  let metadata_model_created =
    {
      Smaws_Lib.Waiter.name = "MetadataModelCreated";
      operation = DescribeMetadataModelCreations.operation;
      to_jmespath = jmespath_of_describe_metadata_model_creations_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_created input

  let metadata_model_creation_cancelled =
    {
      Smaws_Lib.Waiter.name = "MetadataModelCreationCancelled";
      operation = DescribeMetadataModelCreations.operation;
      to_jmespath = jmespath_of_describe_metadata_model_creations_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "CANCELED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_creation_cancelled context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_creation_cancelled input

  let metadata_model_exported_as_script =
    {
      Smaws_Lib.Waiter.name = "MetadataModelExportedAsScript";
      operation = DescribeMetadataModelExportsAsScript.operation;
      to_jmespath = jmespath_of_describe_metadata_model_exports_as_script_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_exported_as_script context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_exported_as_script input

  let metadata_model_exported_to_target =
    {
      Smaws_Lib.Waiter.name = "MetadataModelExportedToTarget";
      operation = DescribeMetadataModelExportsToTarget.operation;
      to_jmespath = jmespath_of_describe_metadata_model_exports_to_target_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_exported_to_target context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_exported_to_target input

  let metadata_model_imported =
    {
      Smaws_Lib.Waiter.name = "MetadataModelImported";
      operation = DescribeMetadataModelImports.operation;
      to_jmespath = jmespath_of_describe_metadata_model_imports_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "SUCCESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Requests[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 60.;
      max_delay = 120.;
    }

  let wait_until_metadata_model_imported context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait metadata_model_imported input

  let replication_instance_available =
    {
      Smaws_Lib.Waiter.name = "ReplicationInstanceAvailable";
      operation = DescribeReplicationInstances.operation;
      to_jmespath = jmespath_of_describe_replication_instances_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "incompatible-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "incompatible-network";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "inaccessible-encryption-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 60.;
      max_delay = 120.;
    }

  let wait_until_replication_instance_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_instance_available input

  let replication_instance_deleted =
    {
      Smaws_Lib.Waiter.name = "ReplicationInstanceDeleted";
      operation = DescribeReplicationInstances.operation;
      to_jmespath = jmespath_of_describe_replication_instances_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationInstances[].ReplicationInstanceStatus";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundFault";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_instance_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_instance_deleted input

  let replication_task_deleted =
    {
      Smaws_Lib.Waiter.name = "ReplicationTaskDeleted";
      operation = DescribeReplicationTasks.operation;
      to_jmespath = jmespath_of_describe_replication_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "ready";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopped";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "running";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundFault";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_task_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_task_deleted input

  let replication_task_ready =
    {
      Smaws_Lib.Waiter.name = "ReplicationTaskReady";
      operation = DescribeReplicationTasks.operation;
      to_jmespath = jmespath_of_describe_replication_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "ready";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "starting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "running";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopping";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopped";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "testing";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_task_ready context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_task_ready input

  let replication_task_running =
    {
      Smaws_Lib.Waiter.name = "ReplicationTaskRunning";
      operation = DescribeReplicationTasks.operation;
      to_jmespath = jmespath_of_describe_replication_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "running";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "ready";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopping";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopped";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "testing";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_task_running context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_task_running input

  let replication_task_stopped =
    {
      Smaws_Lib.Waiter.name = "ReplicationTaskStopped";
      operation = DescribeReplicationTasks.operation;
      to_jmespath = jmespath_of_describe_replication_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "stopped";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "ready";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "starting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "testing";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationTasks[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_task_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_task_stopped input
end
