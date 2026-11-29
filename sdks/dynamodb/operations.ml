open Types
open Service_metadata

module BatchExecuteStatement = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_execute_statement_input) -> [])
      ~input_serializer:(fun (request : batch_execute_statement_input) ->
        Json_serializers.batch_execute_statement_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.BatchExecuteStatement" ~service
      ~output_deserializer:Json_deserializers.batch_execute_statement_output_of_yojson
      ~error_deserializer

  let request context (request : batch_execute_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_execute_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetItem = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : batch_get_item_input) ->
        [
          ("ResourceArnList", Smaws_Lib.Endpoints.String_array (List.map fst request.request_items));
        ])
      ~input_serializer:(fun (request : batch_get_item_input) ->
        Json_serializers.batch_get_item_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.BatchGetItem" ~service
      ~output_deserializer:Json_deserializers.batch_get_item_output_of_yojson ~error_deserializer

  let request context (request : batch_get_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchWriteItem = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ItemCollectionSizeLimitExceededException _ ->
        "com.amazonaws.dynamodb#ItemCollectionSizeLimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `ReplicatedWriteConflictException _ ->
        "com.amazonaws.dynamodb#ReplicatedWriteConflictException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ItemCollectionSizeLimitExceededException" ->
          `ItemCollectionSizeLimitExceededException
            (Json_deserializers.item_collection_size_limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ReplicatedWriteConflictException" ->
          `ReplicatedWriteConflictException
            (Json_deserializers.replicated_write_conflict_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ReplicatedWriteConflictException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : batch_write_item_input) ->
           [
             ( "ResourceArnList",
               Smaws_Lib.Endpoints.String_array (List.map fst request.request_items) );
           ])
         ~input_serializer:(fun (request : batch_write_item_input) ->
           Json_serializers.batch_write_item_input_to_yojson request)
         ~shape_name:"DynamoDB_20120810.BatchWriteItem" ~service
         ~output_deserializer:Json_deserializers.batch_write_item_output_of_yojson
         ~error_deserializer)

  let request context (request : batch_write_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_write_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBackup = struct
  let error_to_string = function
    | `BackupInUseException _ -> "com.amazonaws.dynamodb#BackupInUseException"
    | `ContinuousBackupsUnavailableException _ ->
        "com.amazonaws.dynamodb#ContinuousBackupsUnavailableException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `TableInUseException _ -> "com.amazonaws.dynamodb#TableInUseException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BackupInUseException" ->
          `BackupInUseException (Json_deserializers.backup_in_use_exception_of_yojson tree path)
      | _, "ContinuousBackupsUnavailableException" ->
          `ContinuousBackupsUnavailableException
            (Json_deserializers.continuous_backups_unavailable_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TableInUseException" ->
          `TableInUseException (Json_deserializers.table_in_use_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : create_backup_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : create_backup_input) ->
        Json_serializers.create_backup_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.CreateBackup" ~service
      ~output_deserializer:Json_deserializers.create_backup_output_of_yojson ~error_deserializer

  let request context (request : create_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlobalTable = struct
  let error_to_string = function
    | `GlobalTableAlreadyExistsException _ ->
        "com.amazonaws.dynamodb#GlobalTableAlreadyExistsException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlobalTableAlreadyExistsException" ->
          `GlobalTableAlreadyExistsException
            (Json_deserializers.global_table_already_exists_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : create_global_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.global_table_name) ])
      ~input_serializer:(fun (request : create_global_table_input) ->
        Json_serializers.create_global_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.CreateGlobalTable" ~service
      ~output_deserializer:Json_deserializers.create_global_table_output_of_yojson
      ~error_deserializer

  let request context (request : create_global_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_global_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTable = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : create_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : create_table_input) ->
        Json_serializers.create_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.CreateTable" ~service
      ~output_deserializer:Json_deserializers.create_table_output_of_yojson ~error_deserializer

  let request context (request : create_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBackup = struct
  let error_to_string = function
    | `BackupInUseException _ -> "com.amazonaws.dynamodb#BackupInUseException"
    | `BackupNotFoundException _ -> "com.amazonaws.dynamodb#BackupNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BackupInUseException" ->
          `BackupInUseException (Json_deserializers.backup_in_use_exception_of_yojson tree path)
      | _, "BackupNotFoundException" ->
          `BackupNotFoundException
            (Json_deserializers.backup_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : delete_backup_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.backup_arn) ])
      ~input_serializer:(fun (request : delete_backup_input) ->
        Json_serializers.delete_backup_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DeleteBackup" ~service
      ~output_deserializer:Json_deserializers.delete_backup_output_of_yojson ~error_deserializer

  let request context (request : delete_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteItem = struct
  let error_to_string = function
    | `ConditionalCheckFailedException _ -> "com.amazonaws.dynamodb#ConditionalCheckFailedException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ItemCollectionSizeLimitExceededException _ ->
        "com.amazonaws.dynamodb#ItemCollectionSizeLimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `ReplicatedWriteConflictException _ ->
        "com.amazonaws.dynamodb#ReplicatedWriteConflictException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionConflictException _ -> "com.amazonaws.dynamodb#TransactionConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionalCheckFailedException" ->
          `ConditionalCheckFailedException
            (Json_deserializers.conditional_check_failed_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ItemCollectionSizeLimitExceededException" ->
          `ItemCollectionSizeLimitExceededException
            (Json_deserializers.item_collection_size_limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ReplicatedWriteConflictException" ->
          `ReplicatedWriteConflictException
            (Json_deserializers.replicated_write_conflict_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionConflictException" ->
          `TransactionConflictException
            (Json_deserializers.transaction_conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ReplicatedWriteConflictException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : delete_item_input) ->
           [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
         ~input_serializer:(fun (request : delete_item_input) ->
           Json_serializers.delete_item_input_to_yojson request)
         ~shape_name:"DynamoDB_20120810.DeleteItem" ~service
         ~output_deserializer:Json_deserializers.delete_item_output_of_yojson ~error_deserializer)

  let request context (request : delete_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `PolicyNotFoundException _ -> "com.amazonaws.dynamodb#PolicyNotFoundException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : delete_resource_policy_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : delete_resource_policy_input) ->
        Json_serializers.delete_resource_policy_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTable = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : delete_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : delete_table_input) ->
        Json_serializers.delete_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DeleteTable" ~service
      ~output_deserializer:Json_deserializers.delete_table_output_of_yojson ~error_deserializer

  let request context (request : delete_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBackup = struct
  let error_to_string = function
    | `BackupNotFoundException _ -> "com.amazonaws.dynamodb#BackupNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BackupNotFoundException" ->
          `BackupNotFoundException
            (Json_deserializers.backup_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_backup_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.backup_arn) ])
      ~input_serializer:(fun (request : describe_backup_input) ->
        Json_serializers.describe_backup_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeBackup" ~service
      ~output_deserializer:Json_deserializers.describe_backup_output_of_yojson ~error_deserializer

  let request context (request : describe_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContinuousBackups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_continuous_backups_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_continuous_backups_input) ->
        Json_serializers.describe_continuous_backups_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeContinuousBackups" ~service
      ~output_deserializer:Json_deserializers.describe_continuous_backups_output_of_yojson
      ~error_deserializer

  let request context (request : describe_continuous_backups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_continuous_backups_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContributorInsights = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_contributor_insights_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_contributor_insights_input) ->
        Json_serializers.describe_contributor_insights_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeContributorInsights" ~service
      ~output_deserializer:Json_deserializers.describe_contributor_insights_output_of_yojson
      ~error_deserializer

  let request context (request : describe_contributor_insights_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_contributor_insights_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_endpoints_request) ->
        Json_serializers.describe_endpoints_request_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeEndpoints" ~service
      ~output_deserializer:Json_deserializers.describe_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExport = struct
  let error_to_string = function
    | `ExportNotFoundException _ -> "com.amazonaws.dynamodb#ExportNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExportNotFoundException" ->
          `ExportNotFoundException
            (Json_deserializers.export_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_export_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.export_arn) ])
      ~input_serializer:(fun (request : describe_export_input) ->
        Json_serializers.describe_export_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeExport" ~service
      ~output_deserializer:Json_deserializers.describe_export_output_of_yojson ~error_deserializer

  let request context (request : describe_export_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGlobalTable = struct
  let error_to_string = function
    | `GlobalTableNotFoundException _ -> "com.amazonaws.dynamodb#GlobalTableNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlobalTableNotFoundException" ->
          `GlobalTableNotFoundException
            (Json_deserializers.global_table_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_global_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.global_table_name) ])
      ~input_serializer:(fun (request : describe_global_table_input) ->
        Json_serializers.describe_global_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeGlobalTable" ~service
      ~output_deserializer:Json_deserializers.describe_global_table_output_of_yojson
      ~error_deserializer

  let request context (request : describe_global_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_global_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGlobalTableSettings = struct
  let error_to_string = function
    | `GlobalTableNotFoundException _ -> "com.amazonaws.dynamodb#GlobalTableNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlobalTableNotFoundException" ->
          `GlobalTableNotFoundException
            (Json_deserializers.global_table_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_global_table_settings_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.global_table_name) ])
      ~input_serializer:(fun (request : describe_global_table_settings_input) ->
        Json_serializers.describe_global_table_settings_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeGlobalTableSettings" ~service
      ~output_deserializer:Json_deserializers.describe_global_table_settings_output_of_yojson
      ~error_deserializer

  let request context (request : describe_global_table_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_global_table_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImport = struct
  let error_to_string = function
    | `ImportNotFoundException _ -> "com.amazonaws.dynamodb#ImportNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImportNotFoundException" ->
          `ImportNotFoundException
            (Json_deserializers.import_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_import_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.import_arn) ])
      ~input_serializer:(fun (request : describe_import_input) ->
        Json_serializers.describe_import_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeImport" ~service
      ~output_deserializer:Json_deserializers.describe_import_output_of_yojson ~error_deserializer

  let request context (request : describe_import_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeKinesisStreamingDestination = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_kinesis_streaming_destination_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_kinesis_streaming_destination_input) ->
        Json_serializers.describe_kinesis_streaming_destination_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeKinesisStreamingDestination" ~service
      ~output_deserializer:
        Json_deserializers.describe_kinesis_streaming_destination_output_of_yojson
      ~error_deserializer

  let request context (request : describe_kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLimits = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_limits_input) -> [])
      ~input_serializer:(fun (request : describe_limits_input) ->
        Json_serializers.describe_limits_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeLimits" ~service
      ~output_deserializer:Json_deserializers.describe_limits_output_of_yojson ~error_deserializer

  let request context (request : describe_limits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_limits_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTable = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_table_input) ->
        Json_serializers.describe_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeTable" ~service
      ~output_deserializer:Json_deserializers.describe_table_output_of_yojson ~error_deserializer

  let request context (request : describe_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTableReplicaAutoScaling = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_table_replica_auto_scaling_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_table_replica_auto_scaling_input) ->
        Json_serializers.describe_table_replica_auto_scaling_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeTableReplicaAutoScaling" ~service
      ~output_deserializer:Json_deserializers.describe_table_replica_auto_scaling_output_of_yojson
      ~error_deserializer

  let request context (request : describe_table_replica_auto_scaling_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_table_replica_auto_scaling_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTimeToLive = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : describe_time_to_live_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : describe_time_to_live_input) ->
        Json_serializers.describe_time_to_live_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DescribeTimeToLive" ~service
      ~output_deserializer:Json_deserializers.describe_time_to_live_output_of_yojson
      ~error_deserializer

  let request context (request : describe_time_to_live_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_time_to_live_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableKinesisStreamingDestination = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : kinesis_streaming_destination_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : kinesis_streaming_destination_input) ->
        Json_serializers.kinesis_streaming_destination_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.DisableKinesisStreamingDestination" ~service
      ~output_deserializer:Json_deserializers.kinesis_streaming_destination_output_of_yojson
      ~error_deserializer

  let request context (request : kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableKinesisStreamingDestination = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : kinesis_streaming_destination_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : kinesis_streaming_destination_input) ->
        Json_serializers.kinesis_streaming_destination_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.EnableKinesisStreamingDestination" ~service
      ~output_deserializer:Json_deserializers.kinesis_streaming_destination_output_of_yojson
      ~error_deserializer

  let request context (request : kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteStatement = struct
  let error_to_string = function
    | `ConditionalCheckFailedException _ -> "com.amazonaws.dynamodb#ConditionalCheckFailedException"
    | `DuplicateItemException _ -> "com.amazonaws.dynamodb#DuplicateItemException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ItemCollectionSizeLimitExceededException _ ->
        "com.amazonaws.dynamodb#ItemCollectionSizeLimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionConflictException _ -> "com.amazonaws.dynamodb#TransactionConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionalCheckFailedException" ->
          `ConditionalCheckFailedException
            (Json_deserializers.conditional_check_failed_exception_of_yojson tree path)
      | _, "DuplicateItemException" ->
          `DuplicateItemException (Json_deserializers.duplicate_item_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ItemCollectionSizeLimitExceededException" ->
          `ItemCollectionSizeLimitExceededException
            (Json_deserializers.item_collection_size_limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionConflictException" ->
          `TransactionConflictException
            (Json_deserializers.transaction_conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_statement_input) -> [])
      ~input_serializer:(fun (request : execute_statement_input) ->
        Json_serializers.execute_statement_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ExecuteStatement" ~service
      ~output_deserializer:Json_deserializers.execute_statement_output_of_yojson ~error_deserializer

  let request context (request : execute_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteTransaction = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.dynamodb#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionCanceledException _ -> "com.amazonaws.dynamodb#TransactionCanceledException"
    | `TransactionInProgressException _ -> "com.amazonaws.dynamodb#TransactionInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionCanceledException" ->
          `TransactionCanceledException
            (Json_deserializers.transaction_canceled_exception_of_yojson tree path)
      | _, "TransactionInProgressException" ->
          `TransactionInProgressException
            (Json_deserializers.transaction_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_transaction_input) -> [])
      ~input_serializer:(fun (request : execute_transaction_input) ->
        Json_serializers.execute_transaction_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ExecuteTransaction" ~service
      ~output_deserializer:Json_deserializers.execute_transaction_output_of_yojson
      ~error_deserializer

  let request context (request : execute_transaction_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_transaction_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExportTableToPointInTime = struct
  let error_to_string = function
    | `ExportConflictException _ -> "com.amazonaws.dynamodb#ExportConflictException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidExportTimeException _ -> "com.amazonaws.dynamodb#InvalidExportTimeException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `PointInTimeRecoveryUnavailableException _ ->
        "com.amazonaws.dynamodb#PointInTimeRecoveryUnavailableException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExportConflictException" ->
          `ExportConflictException
            (Json_deserializers.export_conflict_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidExportTimeException" ->
          `InvalidExportTimeException
            (Json_deserializers.invalid_export_time_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PointInTimeRecoveryUnavailableException" ->
          `PointInTimeRecoveryUnavailableException
            (Json_deserializers.point_in_time_recovery_unavailable_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : export_table_to_point_in_time_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_arn) ])
      ~input_serializer:(fun (request : export_table_to_point_in_time_input) ->
        Json_serializers.export_table_to_point_in_time_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ExportTableToPointInTime" ~service
      ~output_deserializer:Json_deserializers.export_table_to_point_in_time_output_of_yojson
      ~error_deserializer

  let request context (request : export_table_to_point_in_time_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_table_to_point_in_time_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetItem = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : get_item_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : get_item_input) ->
        Json_serializers.get_item_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.GetItem" ~service
      ~output_deserializer:Json_deserializers.get_item_output_of_yojson ~error_deserializer

  let request context (request : get_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `PolicyNotFoundException _ -> "com.amazonaws.dynamodb#PolicyNotFoundException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : get_resource_policy_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : get_resource_policy_input) ->
        Json_serializers.get_resource_policy_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportTable = struct
  let error_to_string = function
    | `ImportConflictException _ -> "com.amazonaws.dynamodb#ImportConflictException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImportConflictException" ->
          `ImportConflictException
            (Json_deserializers.import_conflict_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : import_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_creation_parameters.table_name) ])
      ~input_serializer:(fun (request : import_table_input) ->
        Json_serializers.import_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ImportTable" ~service
      ~output_deserializer:Json_deserializers.import_table_output_of_yojson ~error_deserializer

  let request context (request : import_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListBackups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_backups_input) ->
        List.filter_map Fun.id
          [ Option.map (fun v -> ("ResourceArn", Smaws_Lib.Endpoints.String v)) request.table_name ])
      ~input_serializer:(fun (request : list_backups_input) ->
        Json_serializers.list_backups_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListBackups" ~service
      ~output_deserializer:Json_deserializers.list_backups_output_of_yojson ~error_deserializer

  let request context (request : list_backups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_backups_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListContributorInsights = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_contributor_insights_input) ->
        List.filter_map Fun.id
          [ Option.map (fun v -> ("ResourceArn", Smaws_Lib.Endpoints.String v)) request.table_name ])
      ~input_serializer:(fun (request : list_contributor_insights_input) ->
        Json_serializers.list_contributor_insights_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListContributorInsights" ~service
      ~output_deserializer:Json_deserializers.list_contributor_insights_output_of_yojson
      ~error_deserializer

  let request context (request : list_contributor_insights_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_contributor_insights_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_contributor_insights_input)
          (output : list_contributor_insights_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_contributor_insights_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListExports = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_exports_input) ->
        List.filter_map Fun.id
          [ Option.map (fun v -> ("ResourceArn", Smaws_Lib.Endpoints.String v)) request.table_arn ])
      ~input_serializer:(fun (request : list_exports_input) ->
        Json_serializers.list_exports_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListExports" ~service
      ~output_deserializer:Json_deserializers.list_exports_output_of_yojson ~error_deserializer

  let request context (request : list_exports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_exports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_exports_input) (output : list_exports_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_exports_input) = Smaws_Lib.Direct.pages context paginator input
end

module ListGlobalTables = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_global_tables_input) -> [])
      ~input_serializer:(fun (request : list_global_tables_input) ->
        Json_serializers.list_global_tables_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListGlobalTables" ~service
      ~output_deserializer:Json_deserializers.list_global_tables_output_of_yojson
      ~error_deserializer

  let request context (request : list_global_tables_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_global_tables_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListImports = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_imports_input) ->
        List.filter_map Fun.id
          [ Option.map (fun v -> ("ResourceArn", Smaws_Lib.Endpoints.String v)) request.table_arn ])
      ~input_serializer:(fun (request : list_imports_input) ->
        Json_serializers.list_imports_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListImports" ~service
      ~output_deserializer:Json_deserializers.list_imports_output_of_yojson ~error_deserializer

  let request context (request : list_imports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_imports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_imports_input) (output : list_imports_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_imports_input) = Smaws_Lib.Direct.pages context paginator input
end

module ListTables = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tables_input) -> [])
      ~input_serializer:(fun (request : list_tables_input) ->
        Json_serializers.list_tables_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListTables" ~service
      ~output_deserializer:Json_deserializers.list_tables_output_of_yojson ~error_deserializer

  let request context (request : list_tables_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tables_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tables_input) (output : list_tables_output) ->
          match output.last_evaluated_table_name with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.exclusive_start_table_name = Some token -> None
          | Some token -> Some { input with exclusive_start_table_name = Some token });
    }

  let pages context (input : list_tables_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tables_output) =
    match output.table_names with Some items -> items | None -> []
end

module ListTagsOfResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : list_tags_of_resource_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : list_tags_of_resource_input) ->
        Json_serializers.list_tags_of_resource_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.ListTagsOfResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_of_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_of_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_of_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutItem = struct
  let error_to_string = function
    | `ConditionalCheckFailedException _ -> "com.amazonaws.dynamodb#ConditionalCheckFailedException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ItemCollectionSizeLimitExceededException _ ->
        "com.amazonaws.dynamodb#ItemCollectionSizeLimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `ReplicatedWriteConflictException _ ->
        "com.amazonaws.dynamodb#ReplicatedWriteConflictException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionConflictException _ -> "com.amazonaws.dynamodb#TransactionConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionalCheckFailedException" ->
          `ConditionalCheckFailedException
            (Json_deserializers.conditional_check_failed_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ItemCollectionSizeLimitExceededException" ->
          `ItemCollectionSizeLimitExceededException
            (Json_deserializers.item_collection_size_limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ReplicatedWriteConflictException" ->
          `ReplicatedWriteConflictException
            (Json_deserializers.replicated_write_conflict_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionConflictException" ->
          `TransactionConflictException
            (Json_deserializers.transaction_conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ReplicatedWriteConflictException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : put_item_input) ->
           [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
         ~input_serializer:(fun (request : put_item_input) ->
           Json_serializers.put_item_input_to_yojson request)
         ~shape_name:"DynamoDB_20120810.PutItem" ~service
         ~output_deserializer:Json_deserializers.put_item_output_of_yojson ~error_deserializer)

  let request context (request : put_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `PolicyNotFoundException _ -> "com.amazonaws.dynamodb#PolicyNotFoundException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PolicyNotFoundException" ->
          `PolicyNotFoundException
            (Json_deserializers.policy_not_found_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : put_resource_policy_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : put_resource_policy_input) ->
        Json_serializers.put_resource_policy_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module Query = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : query_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : query_input) ->
        Json_serializers.query_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.Query" ~service
      ~output_deserializer:Json_deserializers.query_output_of_yojson ~error_deserializer

  let request context (request : query_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : query_input) (output : query_output) ->
          match output.last_evaluated_key with
          | None -> None
          | Some token when token = [] -> None
          | Some token when input.exclusive_start_key = Some token -> None
          | Some token -> Some { input with exclusive_start_key = Some token });
    }

  let pages context (input : query_input) = Smaws_Lib.Direct.pages context paginator input
  let items (output : query_output) = match output.items with Some items -> items | None -> []
end

module RestoreTableFromBackup = struct
  let error_to_string = function
    | `BackupInUseException _ -> "com.amazonaws.dynamodb#BackupInUseException"
    | `BackupNotFoundException _ -> "com.amazonaws.dynamodb#BackupNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `TableAlreadyExistsException _ -> "com.amazonaws.dynamodb#TableAlreadyExistsException"
    | `TableInUseException _ -> "com.amazonaws.dynamodb#TableInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BackupInUseException" ->
          `BackupInUseException (Json_deserializers.backup_in_use_exception_of_yojson tree path)
      | _, "BackupNotFoundException" ->
          `BackupNotFoundException
            (Json_deserializers.backup_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TableAlreadyExistsException" ->
          `TableAlreadyExistsException
            (Json_deserializers.table_already_exists_exception_of_yojson tree path)
      | _, "TableInUseException" ->
          `TableInUseException (Json_deserializers.table_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : restore_table_from_backup_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.target_table_name) ])
      ~input_serializer:(fun (request : restore_table_from_backup_input) ->
        Json_serializers.restore_table_from_backup_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.RestoreTableFromBackup" ~service
      ~output_deserializer:Json_deserializers.restore_table_from_backup_output_of_yojson
      ~error_deserializer

  let request context (request : restore_table_from_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_table_from_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreTableToPointInTime = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `InvalidRestoreTimeException _ -> "com.amazonaws.dynamodb#InvalidRestoreTimeException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `PointInTimeRecoveryUnavailableException _ ->
        "com.amazonaws.dynamodb#PointInTimeRecoveryUnavailableException"
    | `TableAlreadyExistsException _ -> "com.amazonaws.dynamodb#TableAlreadyExistsException"
    | `TableInUseException _ -> "com.amazonaws.dynamodb#TableInUseException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "InvalidRestoreTimeException" ->
          `InvalidRestoreTimeException
            (Json_deserializers.invalid_restore_time_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PointInTimeRecoveryUnavailableException" ->
          `PointInTimeRecoveryUnavailableException
            (Json_deserializers.point_in_time_recovery_unavailable_exception_of_yojson tree path)
      | _, "TableAlreadyExistsException" ->
          `TableAlreadyExistsException
            (Json_deserializers.table_already_exists_exception_of_yojson tree path)
      | _, "TableInUseException" ->
          `TableInUseException (Json_deserializers.table_in_use_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : restore_table_to_point_in_time_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.target_table_name) ])
      ~input_serializer:(fun (request : restore_table_to_point_in_time_input) ->
        Json_serializers.restore_table_to_point_in_time_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.RestoreTableToPointInTime" ~service
      ~output_deserializer:Json_deserializers.restore_table_to_point_in_time_output_of_yojson
      ~error_deserializer

  let request context (request : restore_table_to_point_in_time_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_table_to_point_in_time_input) =
    Smaws_Lib.Direct.call context operation request
end

module Scan = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : scan_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : scan_input) ->
        Json_serializers.scan_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.Scan" ~service
      ~output_deserializer:Json_deserializers.scan_output_of_yojson ~error_deserializer

  let request context (request : scan_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : scan_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : scan_input) (output : scan_output) ->
          match output.last_evaluated_key with
          | None -> None
          | Some token when token = [] -> None
          | Some token when input.exclusive_start_key = Some token -> None
          | Some token -> Some { input with exclusive_start_key = Some token });
    }

  let pages context (input : scan_input) = Smaws_Lib.Direct.pages context paginator input
  let items (output : scan_output) = match output.items with Some items -> items | None -> []
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : tag_resource_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TransactGetItems = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionCanceledException _ -> "com.amazonaws.dynamodb#TransactionCanceledException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionCanceledException" ->
          `TransactionCanceledException
            (Json_deserializers.transaction_canceled_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : transact_get_items_input) ->
        [
          ( "ResourceArnList",
            Smaws_Lib.Endpoints.String_array
              (List.map
                 (fun (p__1 : transact_get_item) -> p__1.get.table_name)
                 request.transact_items) );
        ])
      ~input_serializer:(fun (request : transact_get_items_input) ->
        Json_serializers.transact_get_items_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.TransactGetItems" ~service
      ~output_deserializer:Json_deserializers.transact_get_items_output_of_yojson
      ~error_deserializer

  let request context (request : transact_get_items_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : transact_get_items_input) =
    Smaws_Lib.Direct.call context operation request
end

module TransactWriteItems = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.dynamodb#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionCanceledException _ -> "com.amazonaws.dynamodb#TransactionCanceledException"
    | `TransactionInProgressException _ -> "com.amazonaws.dynamodb#TransactionInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionCanceledException" ->
          `TransactionCanceledException
            (Json_deserializers.transaction_canceled_exception_of_yojson tree path)
      | _, "TransactionInProgressException" ->
          `TransactionInProgressException
            (Json_deserializers.transaction_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : transact_write_items_input) ->
        [
          ( "ResourceArnList",
            Smaws_Lib.Endpoints.String_array
              (List.concat_map (List.filter_map Fun.id)
                 (List.map
                    (fun (p__2 : transact_write_item) ->
                      [
                        Option.map
                          (fun (p__3 : condition_check) -> p__3.table_name)
                          p__2.condition_check;
                        Option.map (fun (p__4 : put) -> p__4.table_name) p__2.put;
                        Option.map (fun (p__5 : delete) -> p__5.table_name) p__2.delete;
                        Option.map (fun (p__6 : update) -> p__6.table_name) p__2.update;
                      ])
                    request.transact_items)) );
        ])
      ~input_serializer:(fun (request : transact_write_items_input) ->
        Json_serializers.transact_write_items_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.TransactWriteItems" ~service
      ~output_deserializer:Json_deserializers.transact_write_items_output_of_yojson
      ~error_deserializer

  let request context (request : transact_write_items_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : transact_write_items_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : untag_resource_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.resource_arn) ])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContinuousBackups = struct
  let error_to_string = function
    | `ContinuousBackupsUnavailableException _ ->
        "com.amazonaws.dynamodb#ContinuousBackupsUnavailableException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ContinuousBackupsUnavailableException" ->
          `ContinuousBackupsUnavailableException
            (Json_deserializers.continuous_backups_unavailable_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_continuous_backups_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_continuous_backups_input) ->
        Json_serializers.update_continuous_backups_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateContinuousBackups" ~service
      ~output_deserializer:Json_deserializers.update_continuous_backups_output_of_yojson
      ~error_deserializer

  let request context (request : update_continuous_backups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_continuous_backups_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContributorInsights = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_contributor_insights_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_contributor_insights_input) ->
        Json_serializers.update_contributor_insights_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateContributorInsights" ~service
      ~output_deserializer:Json_deserializers.update_contributor_insights_output_of_yojson
      ~error_deserializer

  let request context (request : update_contributor_insights_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_contributor_insights_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGlobalTable = struct
  let error_to_string = function
    | `GlobalTableNotFoundException _ -> "com.amazonaws.dynamodb#GlobalTableNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ReplicaAlreadyExistsException _ -> "com.amazonaws.dynamodb#ReplicaAlreadyExistsException"
    | `ReplicaNotFoundException _ -> "com.amazonaws.dynamodb#ReplicaNotFoundException"
    | `TableNotFoundException _ -> "com.amazonaws.dynamodb#TableNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlobalTableNotFoundException" ->
          `GlobalTableNotFoundException
            (Json_deserializers.global_table_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ReplicaAlreadyExistsException" ->
          `ReplicaAlreadyExistsException
            (Json_deserializers.replica_already_exists_exception_of_yojson tree path)
      | _, "ReplicaNotFoundException" ->
          `ReplicaNotFoundException
            (Json_deserializers.replica_not_found_exception_of_yojson tree path)
      | _, "TableNotFoundException" ->
          `TableNotFoundException (Json_deserializers.table_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_global_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.global_table_name) ])
      ~input_serializer:(fun (request : update_global_table_input) ->
        Json_serializers.update_global_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateGlobalTable" ~service
      ~output_deserializer:Json_deserializers.update_global_table_output_of_yojson
      ~error_deserializer

  let request context (request : update_global_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_global_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGlobalTableSettings = struct
  let error_to_string = function
    | `GlobalTableNotFoundException _ -> "com.amazonaws.dynamodb#GlobalTableNotFoundException"
    | `IndexNotFoundException _ -> "com.amazonaws.dynamodb#IndexNotFoundException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ReplicaNotFoundException _ -> "com.amazonaws.dynamodb#ReplicaNotFoundException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlobalTableNotFoundException" ->
          `GlobalTableNotFoundException
            (Json_deserializers.global_table_not_found_exception_of_yojson tree path)
      | _, "IndexNotFoundException" ->
          `IndexNotFoundException (Json_deserializers.index_not_found_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ReplicaNotFoundException" ->
          `ReplicaNotFoundException
            (Json_deserializers.replica_not_found_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_global_table_settings_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.global_table_name) ])
      ~input_serializer:(fun (request : update_global_table_settings_input) ->
        Json_serializers.update_global_table_settings_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateGlobalTableSettings" ~service
      ~output_deserializer:Json_deserializers.update_global_table_settings_output_of_yojson
      ~error_deserializer

  let request context (request : update_global_table_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_global_table_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateItem = struct
  let error_to_string = function
    | `ConditionalCheckFailedException _ -> "com.amazonaws.dynamodb#ConditionalCheckFailedException"
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `ItemCollectionSizeLimitExceededException _ ->
        "com.amazonaws.dynamodb#ItemCollectionSizeLimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.dynamodb#ProvisionedThroughputExceededException"
    | `ReplicatedWriteConflictException _ ->
        "com.amazonaws.dynamodb#ReplicatedWriteConflictException"
    | `RequestLimitExceeded _ -> "com.amazonaws.dynamodb#RequestLimitExceeded"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.dynamodb#ThrottlingException"
    | `TransactionConflictException _ -> "com.amazonaws.dynamodb#TransactionConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionalCheckFailedException" ->
          `ConditionalCheckFailedException
            (Json_deserializers.conditional_check_failed_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ItemCollectionSizeLimitExceededException" ->
          `ItemCollectionSizeLimitExceededException
            (Json_deserializers.item_collection_size_limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ReplicatedWriteConflictException" ->
          `ReplicatedWriteConflictException
            (Json_deserializers.replicated_write_conflict_exception_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TransactionConflictException" ->
          `TransactionConflictException
            (Json_deserializers.transaction_conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ReplicatedWriteConflictException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (request : update_item_input) ->
           [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
         ~input_serializer:(fun (request : update_item_input) ->
           Json_serializers.update_item_input_to_yojson request)
         ~shape_name:"DynamoDB_20120810.UpdateItem" ~service
         ~output_deserializer:Json_deserializers.update_item_output_of_yojson ~error_deserializer)

  let request context (request : update_item_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_item_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateKinesisStreamingDestination = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_kinesis_streaming_destination_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_kinesis_streaming_destination_input) ->
        Json_serializers.update_kinesis_streaming_destination_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateKinesisStreamingDestination" ~service
      ~output_deserializer:Json_deserializers.update_kinesis_streaming_destination_output_of_yojson
      ~error_deserializer

  let request context (request : update_kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_kinesis_streaming_destination_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTable = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_table_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_table_input) ->
        Json_serializers.update_table_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateTable" ~service
      ~output_deserializer:Json_deserializers.update_table_output_of_yojson ~error_deserializer

  let request context (request : update_table_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTableReplicaAutoScaling = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_table_replica_auto_scaling_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_table_replica_auto_scaling_input) ->
        Json_serializers.update_table_replica_auto_scaling_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateTableReplicaAutoScaling" ~service
      ~output_deserializer:Json_deserializers.update_table_replica_auto_scaling_output_of_yojson
      ~error_deserializer

  let request context (request : update_table_replica_auto_scaling_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_replica_auto_scaling_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTimeToLive = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodb#InternalServerError"
    | `InvalidEndpointException _ -> "com.amazonaws.dynamodb#InvalidEndpointException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodb#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.dynamodb#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodb#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : update_time_to_live_input) ->
        [ ("ResourceArn", Smaws_Lib.Endpoints.String request.table_name) ])
      ~input_serializer:(fun (request : update_time_to_live_input) ->
        Json_serializers.update_time_to_live_input_to_yojson request)
      ~shape_name:"DynamoDB_20120810.UpdateTimeToLive" ~service
      ~output_deserializer:Json_deserializers.update_time_to_live_output_of_yojson
      ~error_deserializer

  let request context (request : update_time_to_live_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_time_to_live_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_contributor_insights_output
      (x : describe_contributor_insights_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ContributorInsightsMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_contributor_insights_mode v)
            x.contributor_insights_mode );
        ( "FailureException",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failure_exception v)
            x.failure_exception );
        ( "LastUpdateDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_update_date_time );
        ( "ContributorInsightsStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_contributor_insights_status v)
            x.contributor_insights_status );
        ( "ContributorInsightsRuleList",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_contributor_insights_rule_list v)
            x.contributor_insights_rule_list );
        ( "IndexName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_name );
        ( "TableName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_name );
      ]

  and jmespath_of_contributor_insights_mode (x : contributor_insights_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | THROTTLED_KEYS -> "THROTTLED_KEYS"
      | ACCESSED_AND_THROTTLED_KEYS -> "ACCESSED_AND_THROTTLED_KEYS"
      | Unknown_value v -> v)

  and jmespath_of_failure_exception (x : failure_exception) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ExceptionDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.exception_description );
        ( "ExceptionName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.exception_name
        );
      ]

  and jmespath_of_contributor_insights_status (x : contributor_insights_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | DISABLED -> "DISABLED"
      | DISABLING -> "DISABLING"
      | ENABLED -> "ENABLED"
      | ENABLING -> "ENABLING"
      | Unknown_value v -> v)

  and jmespath_of_contributor_insights_rule_list (x : contributor_insights_rule_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_describe_export_output (x : describe_export_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ExportDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_export_description v)
            x.export_description );
      ]

  and jmespath_of_export_description (x : export_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IncrementalExportSpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_incremental_export_specification v)
            x.incremental_export_specification );
        ( "ExportType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_export_type v) x.export_type );
        ( "ItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.item_count );
        ( "BilledSizeBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.billed_size_bytes );
        ( "ExportFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_export_format v) x.export_format
        );
        ( "FailureMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.failure_message );
        ( "FailureCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_code
        );
        ( "S3SseKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.s3_sse_kms_key_id );
        ( "S3SseAlgorithm",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_s3_sse_algorithm v)
            x.s3_sse_algorithm );
        ( "S3Prefix",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_prefix );
        ( "S3BucketOwner",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.s3_bucket_owner );
        ( "S3Bucket",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_bucket );
        ( "ClientToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.client_token
        );
        ( "ExportTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.export_time );
        ( "TableId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_id );
        ( "TableArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_arn );
        ( "ExportManifest",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.export_manifest );
        ( "EndTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "ExportStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_export_status v) x.export_status
        );
        ( "ExportArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.export_arn );
      ]

  and jmespath_of_incremental_export_specification (x : incremental_export_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ExportViewType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_export_view_type v)
            x.export_view_type );
        ( "ExportToTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.export_to_time );
        ( "ExportFromTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.export_from_time );
      ]

  and jmespath_of_export_view_type (x : export_view_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NEW_AND_OLD_IMAGES -> "NEW_AND_OLD_IMAGES"
      | NEW_IMAGE -> "NEW_IMAGE"
      | Unknown_value v -> v)

  and jmespath_of_export_type (x : export_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INCREMENTAL_EXPORT -> "INCREMENTAL_EXPORT"
      | FULL_EXPORT -> "FULL_EXPORT"
      | Unknown_value v -> v)

  and jmespath_of_export_format (x : export_format) =
    Smaws_Lib.Jmespath.String
      (match x with ION -> "ION" | DYNAMODB_JSON -> "DYNAMODB_JSON" | Unknown_value v -> v)

  and jmespath_of_s3_sse_algorithm (x : s3_sse_algorithm) =
    Smaws_Lib.Jmespath.String
      (match x with KMS -> "KMS" | AES256 -> "AES256" | Unknown_value v -> v)

  and jmespath_of_export_status (x : export_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | COMPLETED -> "COMPLETED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_describe_import_output (x : describe_import_output) =
    Smaws_Lib.Jmespath.Object
      [
        ("ImportTableDescription", jmespath_of_import_table_description x.import_table_description);
      ]

  and jmespath_of_import_table_description (x : import_table_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "FailureMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.failure_message );
        ( "FailureCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_code
        );
        ( "ImportedItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.imported_item_count );
        ( "ProcessedItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.processed_item_count );
        ( "ProcessedSizeBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.processed_size_bytes );
        ( "EndTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "TableCreationParameters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_table_creation_parameters v)
            x.table_creation_parameters );
        ( "InputCompressionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_input_compression_type v)
            x.input_compression_type );
        ( "InputFormatOptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_input_format_options v)
            x.input_format_options );
        ( "InputFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_input_format v) x.input_format );
        ( "CloudWatchLogGroupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cloud_watch_log_group_arn );
        ( "ErrorCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.error_count );
        ( "S3BucketSource",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_s3_bucket_source v)
            x.s3_bucket_source );
        ( "ClientToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.client_token
        );
        ( "TableId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_id );
        ( "TableArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_arn );
        ( "ImportStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_import_status v) x.import_status
        );
        ( "ImportArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.import_arn );
      ]

  and jmespath_of_table_creation_parameters (x : table_creation_parameters) =
    Smaws_Lib.Jmespath.Object
      [
        ( "GlobalSecondaryIndexes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_secondary_index_list v)
            x.global_secondary_indexes );
        ( "SSESpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sse_specification v)
            x.sse_specification );
        ( "OnDemandThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput v)
            x.on_demand_throughput );
        ( "ProvisionedThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput v)
            x.provisioned_throughput );
        ( "BillingMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_billing_mode v) x.billing_mode );
        ("KeySchema", jmespath_of_key_schema x.key_schema);
        ("AttributeDefinitions", jmespath_of_attribute_definitions x.attribute_definitions);
        ("TableName", Smaws_Lib.Jmespath.String x.table_name);
      ]

  and jmespath_of_global_secondary_index_list (x : global_secondary_index_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_global_secondary_index v) x)

  and jmespath_of_global_secondary_index (x : global_secondary_index) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WarmThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_warm_throughput v)
            x.warm_throughput );
        ( "OnDemandThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput v)
            x.on_demand_throughput );
        ( "ProvisionedThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput v)
            x.provisioned_throughput );
        ("Projection", jmespath_of_projection x.projection);
        ("KeySchema", jmespath_of_key_schema x.key_schema);
        ("IndexName", Smaws_Lib.Jmespath.String x.index_name);
      ]

  and jmespath_of_warm_throughput (x : warm_throughput) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WriteUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.write_units_per_second );
        ( "ReadUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.read_units_per_second );
      ]

  and jmespath_of_on_demand_throughput (x : on_demand_throughput) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MaxWriteRequestUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.max_write_request_units );
        ( "MaxReadRequestUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.max_read_request_units );
      ]

  and jmespath_of_provisioned_throughput (x : provisioned_throughput) =
    Smaws_Lib.Jmespath.Object
      [
        ("WriteCapacityUnits", Smaws_Lib.Waiter.Convert.of_int64 x.write_capacity_units);
        ("ReadCapacityUnits", Smaws_Lib.Waiter.Convert.of_int64 x.read_capacity_units);
      ]

  and jmespath_of_projection (x : projection) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NonKeyAttributes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_non_key_attribute_name_list v)
            x.non_key_attributes );
        ( "ProjectionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_projection_type v)
            x.projection_type );
      ]

  and jmespath_of_non_key_attribute_name_list (x : non_key_attribute_name_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_projection_type (x : projection_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INCLUDE -> "INCLUDE"
      | KEYS_ONLY -> "KEYS_ONLY"
      | ALL -> "ALL"
      | Unknown_value v -> v)

  and jmespath_of_key_schema (x : key_schema) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_key_schema_element v) x)

  and jmespath_of_key_schema_element (x : key_schema_element) =
    Smaws_Lib.Jmespath.Object
      [
        ("KeyType", jmespath_of_key_type x.key_type);
        ("AttributeName", Smaws_Lib.Jmespath.String x.attribute_name);
      ]

  and jmespath_of_key_type (x : key_type) =
    Smaws_Lib.Jmespath.String
      (match x with RANGE -> "RANGE" | HASH -> "HASH" | Unknown_value v -> v)

  and jmespath_of_sse_specification (x : sse_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KMSMasterKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.kms_master_key_id );
        ("SSEType", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_sse_type v) x.sse_type);
        ( "Enabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.enabled );
      ]

  and jmespath_of_sse_type (x : sse_type) =
    Smaws_Lib.Jmespath.String
      (match x with KMS -> "KMS" | AES256 -> "AES256" | Unknown_value v -> v)

  and jmespath_of_billing_mode (x : billing_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PAY_PER_REQUEST -> "PAY_PER_REQUEST"
      | PROVISIONED -> "PROVISIONED"
      | Unknown_value v -> v)

  and jmespath_of_attribute_definitions (x : attribute_definitions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_attribute_definition v) x)

  and jmespath_of_attribute_definition (x : attribute_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ("AttributeType", jmespath_of_scalar_attribute_type x.attribute_type);
        ("AttributeName", Smaws_Lib.Jmespath.String x.attribute_name);
      ]

  and jmespath_of_scalar_attribute_type (x : scalar_attribute_type) =
    Smaws_Lib.Jmespath.String (match x with B -> "B" | N -> "N" | S -> "S" | Unknown_value v -> v)

  and jmespath_of_input_compression_type (x : input_compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with NONE -> "NONE" | ZSTD -> "ZSTD" | GZIP -> "GZIP" | Unknown_value v -> v)

  and jmespath_of_input_format_options (x : input_format_options) =
    Smaws_Lib.Jmespath.Object
      [ ("Csv", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_csv_options v) x.csv) ]

  and jmespath_of_csv_options (x : csv_options) =
    Smaws_Lib.Jmespath.Object
      [
        ( "HeaderList",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_csv_header_list v) x.header_list
        );
        ( "Delimiter",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.delimiter );
      ]

  and jmespath_of_csv_header_list (x : csv_header_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_input_format (x : input_format) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CSV -> "CSV"
      | ION -> "ION"
      | DYNAMODB_JSON -> "DYNAMODB_JSON"
      | Unknown_value v -> v)

  and jmespath_of_s3_bucket_source (x : s3_bucket_source) =
    Smaws_Lib.Jmespath.Object
      [
        ( "S3KeyPrefix",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_key_prefix
        );
        ("S3Bucket", Smaws_Lib.Jmespath.String x.s3_bucket);
        ( "S3BucketOwner",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.s3_bucket_owner );
      ]

  and jmespath_of_import_status (x : import_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | CANCELLED -> "CANCELLED"
      | CANCELLING -> "CANCELLING"
      | COMPLETED -> "COMPLETED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_describe_kinesis_streaming_destination_output
      (x : describe_kinesis_streaming_destination_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KinesisDataStreamDestinations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kinesis_data_stream_destinations v)
            x.kinesis_data_stream_destinations );
        ( "TableName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_name );
      ]

  and jmespath_of_kinesis_data_stream_destinations (x : kinesis_data_stream_destinations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_kinesis_data_stream_destination v) x)

  and jmespath_of_kinesis_data_stream_destination (x : kinesis_data_stream_destination) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ApproximateCreationDateTimePrecision",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_approximate_creation_date_time_precision v)
            x.approximate_creation_date_time_precision );
        ( "DestinationStatusDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.destination_status_description );
        ( "DestinationStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_destination_status v)
            x.destination_status );
        ( "StreamArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stream_arn );
      ]

  and jmespath_of_approximate_creation_date_time_precision
      (x : approximate_creation_date_time_precision) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MICROSECOND -> "MICROSECOND"
      | MILLISECOND -> "MILLISECOND"
      | Unknown_value v -> v)

  and jmespath_of_destination_status (x : destination_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATING -> "UPDATING"
      | ENABLE_FAILED -> "ENABLE_FAILED"
      | DISABLED -> "DISABLED"
      | DISABLING -> "DISABLING"
      | ACTIVE -> "ACTIVE"
      | ENABLING -> "ENABLING"
      | Unknown_value v -> v)

  and jmespath_of_describe_table_output (x : describe_table_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Table",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_table_description v) x.table );
      ]

  and jmespath_of_table_description (x : table_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MultiRegionConsistency",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_multi_region_consistency v)
            x.multi_region_consistency );
        ( "WarmThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_table_warm_throughput_description v)
            x.warm_throughput );
        ( "OnDemandThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput v)
            x.on_demand_throughput );
        ( "DeletionProtectionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.deletion_protection_enabled );
        ( "TableClassSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_table_class_summary v)
            x.table_class_summary );
        ( "ArchivalSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_archival_summary v)
            x.archival_summary );
        ( "SSEDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sse_description v)
            x.sse_description );
        ( "RestoreSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_restore_summary v)
            x.restore_summary );
        ( "GlobalTableSettingsReplicationMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_table_settings_replication_mode v)
            x.global_table_settings_replication_mode );
        ( "GlobalTableWitnesses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_table_witness_description_list v)
            x.global_table_witnesses );
        ( "Replicas",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replica_description_list v)
            x.replicas );
        ( "GlobalTableVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.global_table_version );
        ( "LatestStreamArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.latest_stream_arn );
        ( "LatestStreamLabel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.latest_stream_label );
        ( "StreamSpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stream_specification v)
            x.stream_specification );
        ( "GlobalSecondaryIndexes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_secondary_index_description_list v)
            x.global_secondary_indexes );
        ( "LocalSecondaryIndexes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_local_secondary_index_description_list v)
            x.local_secondary_indexes );
        ( "BillingModeSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_billing_mode_summary v)
            x.billing_mode_summary );
        ( "TableId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_id );
        ( "TableArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_arn );
        ( "ItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.item_count );
        ( "TableSizeBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.table_size_bytes );
        ( "ProvisionedThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput_description v)
            x.provisioned_throughput );
        ( "CreationDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_date_time );
        ( "TableStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_table_status v) x.table_status );
        ( "KeySchema",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_schema v) x.key_schema );
        ( "TableName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.table_name );
        ( "AttributeDefinitions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_attribute_definitions v)
            x.attribute_definitions );
      ]

  and jmespath_of_multi_region_consistency (x : multi_region_consistency) =
    Smaws_Lib.Jmespath.String
      (match x with STRONG -> "STRONG" | EVENTUAL -> "EVENTUAL" | Unknown_value v -> v)

  and jmespath_of_table_warm_throughput_description (x : table_warm_throughput_description) =
    Smaws_Lib.Jmespath.Object
      [
        ("Status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_table_status v) x.status);
        ( "WriteUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.write_units_per_second );
        ( "ReadUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.read_units_per_second );
      ]

  and jmespath_of_table_status (x : table_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REPLICATION_NOT_AUTHORIZED -> "REPLICATION_NOT_AUTHORIZED"
      | ARCHIVED -> "ARCHIVED"
      | ARCHIVING -> "ARCHIVING"
      | INACCESSIBLE_ENCRYPTION_CREDENTIALS -> "INACCESSIBLE_ENCRYPTION_CREDENTIALS"
      | ACTIVE -> "ACTIVE"
      | DELETING -> "DELETING"
      | UPDATING -> "UPDATING"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_table_class_summary (x : table_class_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LastUpdateDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_update_date_time );
        ( "TableClass",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_table_class v) x.table_class );
      ]

  and jmespath_of_table_class (x : table_class) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STANDARD_INFREQUENT_ACCESS -> "STANDARD_INFREQUENT_ACCESS"
      | STANDARD -> "STANDARD"
      | Unknown_value v -> v)

  and jmespath_of_archival_summary (x : archival_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ArchivalBackupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.archival_backup_arn );
        ( "ArchivalReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.archival_reason );
        ( "ArchivalDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.archival_date_time );
      ]

  and jmespath_of_sse_description (x : sse_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InaccessibleEncryptionDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.inaccessible_encryption_date_time );
        ( "KMSMasterKeyArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.kms_master_key_arn );
        ("SSEType", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_sse_type v) x.sse_type);
        ("Status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_sse_status v) x.status);
      ]

  and jmespath_of_sse_status (x : sse_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATING -> "UPDATING"
      | DISABLED -> "DISABLED"
      | DISABLING -> "DISABLING"
      | ENABLED -> "ENABLED"
      | ENABLING -> "ENABLING"
      | Unknown_value v -> v)

  and jmespath_of_restore_summary (x : restore_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ("RestoreInProgress", Smaws_Lib.Jmespath.Bool x.restore_in_progress);
        ("RestoreDateTime", Smaws_Lib.Waiter.Convert.of_timestamp x.restore_date_time);
        ( "SourceTableArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_table_arn );
        ( "SourceBackupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_backup_arn );
      ]

  and jmespath_of_global_table_settings_replication_mode
      (x : global_table_settings_replication_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ENABLED_WITH_OVERRIDES -> "ENABLED_WITH_OVERRIDES"
      | DISABLED -> "DISABLED"
      | ENABLED -> "ENABLED"
      | Unknown_value v -> v)

  and jmespath_of_global_table_witness_description_list (x : global_table_witness_description_list)
      =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_global_table_witness_description v) x)

  and jmespath_of_global_table_witness_description (x : global_table_witness_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WitnessStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_witness_status v)
            x.witness_status );
        ( "RegionName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.region_name );
      ]

  and jmespath_of_witness_status (x : witness_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ACTIVE -> "ACTIVE"
      | DELETING -> "DELETING"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_replica_description_list (x : replica_description_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_replica_description v) x)

  and jmespath_of_replica_description (x : replica_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "GlobalTableSettingsReplicationMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_table_settings_replication_mode v)
            x.global_table_settings_replication_mode );
        ( "ReplicaTableClassSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_table_class_summary v)
            x.replica_table_class_summary );
        ( "ReplicaInaccessibleDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.replica_inaccessible_date_time );
        ( "GlobalSecondaryIndexes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replica_global_secondary_index_description_list v)
            x.global_secondary_indexes );
        ( "WarmThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_table_warm_throughput_description v)
            x.warm_throughput );
        ( "OnDemandThroughputOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput_override v)
            x.on_demand_throughput_override );
        ( "ProvisionedThroughputOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput_override v)
            x.provisioned_throughput_override );
        ( "KMSMasterKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.kms_master_key_id );
        ( "ReplicaStatusPercentProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replica_status_percent_progress );
        ( "ReplicaStatusDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replica_status_description );
        ( "ReplicaArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.replica_arn );
        ( "ReplicaStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replica_status v)
            x.replica_status );
        ( "RegionName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.region_name );
      ]

  and jmespath_of_replica_global_secondary_index_description_list
      (x : replica_global_secondary_index_description_list) =
    Smaws_Lib.Jmespath.List
      (List.map (fun v -> jmespath_of_replica_global_secondary_index_description v) x)

  and jmespath_of_replica_global_secondary_index_description
      (x : replica_global_secondary_index_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WarmThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_secondary_index_warm_throughput_description v)
            x.warm_throughput );
        ( "OnDemandThroughputOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput_override v)
            x.on_demand_throughput_override );
        ( "ProvisionedThroughputOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput_override v)
            x.provisioned_throughput_override );
        ( "IndexName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_name );
      ]

  and jmespath_of_global_secondary_index_warm_throughput_description
      (x : global_secondary_index_warm_throughput_description) =
    Smaws_Lib.Jmespath.Object
      [
        ("Status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_index_status v) x.status);
        ( "WriteUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.write_units_per_second );
        ( "ReadUnitsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.read_units_per_second );
      ]

  and jmespath_of_index_status (x : index_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ACTIVE -> "ACTIVE"
      | DELETING -> "DELETING"
      | UPDATING -> "UPDATING"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_on_demand_throughput_override (x : on_demand_throughput_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MaxReadRequestUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.max_read_request_units );
      ]

  and jmespath_of_provisioned_throughput_override (x : provisioned_throughput_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReadCapacityUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.read_capacity_units );
      ]

  and jmespath_of_replica_status (x : replica_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REPLICATION_NOT_AUTHORIZED -> "REPLICATION_NOT_AUTHORIZED"
      | ARCHIVED -> "ARCHIVED"
      | ARCHIVING -> "ARCHIVING"
      | INACCESSIBLE_ENCRYPTION_CREDENTIALS -> "INACCESSIBLE_ENCRYPTION_CREDENTIALS"
      | REGION_DISABLED -> "REGION_DISABLED"
      | ACTIVE -> "ACTIVE"
      | DELETING -> "DELETING"
      | UPDATING -> "UPDATING"
      | CREATION_FAILED -> "CREATION_FAILED"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_stream_specification (x : stream_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StreamViewType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stream_view_type v)
            x.stream_view_type );
        ("StreamEnabled", Smaws_Lib.Jmespath.Bool x.stream_enabled);
      ]

  and jmespath_of_stream_view_type (x : stream_view_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | KEYS_ONLY -> "KEYS_ONLY"
      | NEW_AND_OLD_IMAGES -> "NEW_AND_OLD_IMAGES"
      | OLD_IMAGE -> "OLD_IMAGE"
      | NEW_IMAGE -> "NEW_IMAGE"
      | Unknown_value v -> v)

  and jmespath_of_global_secondary_index_description_list
      (x : global_secondary_index_description_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_global_secondary_index_description v) x)

  and jmespath_of_global_secondary_index_description (x : global_secondary_index_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WarmThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_secondary_index_warm_throughput_description v)
            x.warm_throughput );
        ( "OnDemandThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_demand_throughput v)
            x.on_demand_throughput );
        ( "IndexArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_arn );
        ( "ItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.item_count );
        ( "IndexSizeBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.index_size_bytes );
        ( "ProvisionedThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_provisioned_throughput_description v)
            x.provisioned_throughput );
        ( "Backfilling",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.backfilling );
        ( "IndexStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_index_status v) x.index_status );
        ( "Projection",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_projection v) x.projection );
        ( "KeySchema",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_schema v) x.key_schema );
        ( "IndexName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_name );
      ]

  and jmespath_of_provisioned_throughput_description (x : provisioned_throughput_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WriteCapacityUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.write_capacity_units );
        ( "ReadCapacityUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.read_capacity_units );
        ( "NumberOfDecreasesToday",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.number_of_decreases_today );
        ( "LastDecreaseDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_decrease_date_time );
        ( "LastIncreaseDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_increase_date_time );
      ]

  and jmespath_of_local_secondary_index_description_list
      (x : local_secondary_index_description_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_local_secondary_index_description v) x)

  and jmespath_of_local_secondary_index_description (x : local_secondary_index_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IndexArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_arn );
        ( "ItemCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.item_count );
        ( "IndexSizeBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.index_size_bytes );
        ( "Projection",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_projection v) x.projection );
        ( "KeySchema",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_key_schema v) x.key_schema );
        ( "IndexName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.index_name );
      ]

  and jmespath_of_billing_mode_summary (x : billing_mode_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LastUpdateToPayPerRequestDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_update_to_pay_per_request_date_time );
        ( "BillingMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_billing_mode v) x.billing_mode );
      ]

  let contributor_insights_enabled =
    {
      Smaws_Lib.Waiter.name = "ContributorInsightsEnabled";
      operation = DescribeContributorInsights.operation;
      to_jmespath = jmespath_of_describe_contributor_insights_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ContributorInsightsStatus";
                  expected = "ENABLED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ContributorInsightsStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_contributor_insights_enabled context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait contributor_insights_enabled input

  let export_completed =
    {
      Smaws_Lib.Waiter.name = "ExportCompleted";
      operation = DescribeExport.operation;
      to_jmespath = jmespath_of_describe_export_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportDescription.ExportStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportDescription.ExportStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_export_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait export_completed input

  let import_completed =
    {
      Smaws_Lib.Waiter.name = "ImportCompleted";
      operation = DescribeImport.operation;
      to_jmespath = jmespath_of_describe_import_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportTableDescription.ImportStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportTableDescription.ImportStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportTableDescription.ImportStatus";
                  expected = "CANCELLED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_import_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait import_completed input

  let kinesis_streaming_destination_active =
    {
      Smaws_Lib.Waiter.name = "KinesisStreamingDestinationActive";
      operation = DescribeKinesisStreamingDestination.operation;
      to_jmespath = jmespath_of_describe_kinesis_streaming_destination_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "KinesisDataStreamDestinations[].DestinationStatus";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path =
                    "length(KinesisDataStreamDestinations) > `0`  && \
                     length(KinesisDataStreamDestinations[?DestinationStatus == 'DISABLED' || \
                     DestinationStatus == 'ENABLE_FAILED']) ==  \
                     length(KinesisDataStreamDestinations)";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_kinesis_streaming_destination_active context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait kinesis_streaming_destination_active input

  let table_exists =
    {
      Smaws_Lib.Waiter.name = "TableExists";
      operation = DescribeTable.operation;
      to_jmespath = jmespath_of_describe_table_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Table.TableStatus";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_table_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait table_exists input

  let table_not_exists =
    {
      Smaws_Lib.Waiter.name = "TableNotExists";
      operation = DescribeTable.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_table_not_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait table_not_exists input
end
