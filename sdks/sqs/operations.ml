open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `OverLimit of over_limit
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation
    | `ResourceNotFoundException of resource_not_found_exception
    | `MessageNotInflight of message_not_inflight
    | `ReceiptHandleIsInvalid of receipt_handle_is_invalid
    | `BatchEntryIdsNotDistinct of batch_entry_ids_not_distinct
    | `EmptyBatchRequest of empty_batch_request
    | `InvalidBatchEntryId of invalid_batch_entry_id
    | `TooManyEntriesInBatchRequest of too_many_entries_in_batch_request
    | `InvalidAttributeName of invalid_attribute_name
    | `InvalidAttributeValue of invalid_attribute_value
    | `QueueDeletedRecently of queue_deleted_recently
    | `QueueNameExists of queue_name_exists
    | `InvalidIdFormat of invalid_id_format
    | `PurgeQueueInProgress of purge_queue_in_progress
    | `KmsAccessDenied of kms_access_denied
    | `KmsDisabled of kms_disabled
    | `KmsInvalidKeyUsage of kms_invalid_key_usage
    | `KmsInvalidState of kms_invalid_state
    | `KmsNotFound of kms_not_found
    | `KmsOptInRequired of kms_opt_in_required
    | `KmsThrottled of kms_throttled
    | `InvalidMessageContents of invalid_message_contents
    | `BatchRequestTooLong of batch_request_too_long ]

  let error_to_string = function
    | `InvalidAddress _ -> "com.amazonaws.sqs#InvalidAddress"
    | `InvalidSecurity _ -> "com.amazonaws.sqs#InvalidSecurity"
    | `OverLimit _ -> "com.amazonaws.sqs#OverLimit"
    | `QueueDoesNotExist _ -> "com.amazonaws.sqs#QueueDoesNotExist"
    | `RequestThrottled _ -> "com.amazonaws.sqs#RequestThrottled"
    | `UnsupportedOperation _ -> "com.amazonaws.sqs#UnsupportedOperation"
    | `ResourceNotFoundException _ -> "com.amazonaws.sqs#ResourceNotFoundException"
    | `MessageNotInflight _ -> "com.amazonaws.sqs#MessageNotInflight"
    | `ReceiptHandleIsInvalid _ -> "com.amazonaws.sqs#ReceiptHandleIsInvalid"
    | `BatchEntryIdsNotDistinct _ -> "com.amazonaws.sqs#BatchEntryIdsNotDistinct"
    | `EmptyBatchRequest _ -> "com.amazonaws.sqs#EmptyBatchRequest"
    | `InvalidBatchEntryId _ -> "com.amazonaws.sqs#InvalidBatchEntryId"
    | `TooManyEntriesInBatchRequest _ -> "com.amazonaws.sqs#TooManyEntriesInBatchRequest"
    | `InvalidAttributeName _ -> "com.amazonaws.sqs#InvalidAttributeName"
    | `InvalidAttributeValue _ -> "com.amazonaws.sqs#InvalidAttributeValue"
    | `QueueDeletedRecently _ -> "com.amazonaws.sqs#QueueDeletedRecently"
    | `QueueNameExists _ -> "com.amazonaws.sqs#QueueNameExists"
    | `InvalidIdFormat _ -> "com.amazonaws.sqs#InvalidIdFormat"
    | `PurgeQueueInProgress _ -> "com.amazonaws.sqs#PurgeQueueInProgress"
    | `KmsAccessDenied _ -> "com.amazonaws.sqs#KmsAccessDenied"
    | `KmsDisabled _ -> "com.amazonaws.sqs#KmsDisabled"
    | `KmsInvalidKeyUsage _ -> "com.amazonaws.sqs#KmsInvalidKeyUsage"
    | `KmsInvalidState _ -> "com.amazonaws.sqs#KmsInvalidState"
    | `KmsNotFound _ -> "com.amazonaws.sqs#KmsNotFound"
    | `KmsOptInRequired _ -> "com.amazonaws.sqs#KmsOptInRequired"
    | `KmsThrottled _ -> "com.amazonaws.sqs#KmsThrottled"
    | `InvalidMessageContents _ -> "com.amazonaws.sqs#InvalidMessageContents"
    | `BatchRequestTooLong _ -> "com.amazonaws.sqs#BatchRequestTooLong"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidAddress" ->
          `InvalidAddress (Json_deserializers.invalid_address_of_yojson tree path)
      | _, "InvalidSecurity" ->
          `InvalidSecurity (Json_deserializers.invalid_security_of_yojson tree path)
      | _, "OverLimit" -> `OverLimit (Json_deserializers.over_limit_of_yojson tree path)
      | _, "QueueDoesNotExist" ->
          `QueueDoesNotExist (Json_deserializers.queue_does_not_exist_of_yojson tree path)
      | _, "RequestThrottled" ->
          `RequestThrottled (Json_deserializers.request_throttled_of_yojson tree path)
      | _, "UnsupportedOperation" ->
          `UnsupportedOperation (Json_deserializers.unsupported_operation_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "MessageNotInflight" ->
          `MessageNotInflight (Json_deserializers.message_not_inflight_of_yojson tree path)
      | _, "ReceiptHandleIsInvalid" ->
          `ReceiptHandleIsInvalid (Json_deserializers.receipt_handle_is_invalid_of_yojson tree path)
      | _, "BatchEntryIdsNotDistinct" ->
          `BatchEntryIdsNotDistinct
            (Json_deserializers.batch_entry_ids_not_distinct_of_yojson tree path)
      | _, "EmptyBatchRequest" ->
          `EmptyBatchRequest (Json_deserializers.empty_batch_request_of_yojson tree path)
      | _, "InvalidBatchEntryId" ->
          `InvalidBatchEntryId (Json_deserializers.invalid_batch_entry_id_of_yojson tree path)
      | _, "TooManyEntriesInBatchRequest" ->
          `TooManyEntriesInBatchRequest
            (Json_deserializers.too_many_entries_in_batch_request_of_yojson tree path)
      | _, "InvalidAttributeName" ->
          `InvalidAttributeName (Json_deserializers.invalid_attribute_name_of_yojson tree path)
      | _, "InvalidAttributeValue" ->
          `InvalidAttributeValue (Json_deserializers.invalid_attribute_value_of_yojson tree path)
      | _, "QueueDeletedRecently" ->
          `QueueDeletedRecently (Json_deserializers.queue_deleted_recently_of_yojson tree path)
      | _, "QueueNameExists" ->
          `QueueNameExists (Json_deserializers.queue_name_exists_of_yojson tree path)
      | _, "InvalidIdFormat" ->
          `InvalidIdFormat (Json_deserializers.invalid_id_format_of_yojson tree path)
      | _, "PurgeQueueInProgress" ->
          `PurgeQueueInProgress (Json_deserializers.purge_queue_in_progress_of_yojson tree path)
      | _, "KmsAccessDenied" ->
          `KmsAccessDenied (Json_deserializers.kms_access_denied_of_yojson tree path)
      | _, "KmsDisabled" -> `KmsDisabled (Json_deserializers.kms_disabled_of_yojson tree path)
      | _, "KmsInvalidKeyUsage" ->
          `KmsInvalidKeyUsage (Json_deserializers.kms_invalid_key_usage_of_yojson tree path)
      | _, "KmsInvalidState" ->
          `KmsInvalidState (Json_deserializers.kms_invalid_state_of_yojson tree path)
      | _, "KmsNotFound" -> `KmsNotFound (Json_deserializers.kms_not_found_of_yojson tree path)
      | _, "KmsOptInRequired" ->
          `KmsOptInRequired (Json_deserializers.kms_opt_in_required_of_yojson tree path)
      | _, "KmsThrottled" -> `KmsThrottled (Json_deserializers.kms_throttled_of_yojson tree path)
      | _, "InvalidMessageContents" ->
          `InvalidMessageContents (Json_deserializers.invalid_message_contents_of_yojson tree path)
      | _, "BatchRequestTooLong" ->
          `BatchRequestTooLong (Json_deserializers.batch_request_too_long_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddPermission = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `OverLimit of over_limit
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_permission_request) -> [])
      ~input_serializer:(fun (request : add_permission_request) ->
        Json_serializers.add_permission_request_to_yojson request)
      ~shape_name:"AmazonSQS.AddPermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : add_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMessageMoveTask = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `RequestThrottled of request_throttled
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_message_move_task_request) -> [])
      ~input_serializer:(fun (request : cancel_message_move_task_request) ->
        Json_serializers.cancel_message_move_task_request_to_yojson request)
      ~shape_name:"AmazonSQS.CancelMessageMoveTask" ~service
      ~output_deserializer:Json_deserializers.cancel_message_move_task_result_of_yojson
      ~error_deserializer

  let request context (request : cancel_message_move_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_message_move_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module ChangeMessageVisibility = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `MessageNotInflight of message_not_inflight
    | `QueueDoesNotExist of queue_does_not_exist
    | `ReceiptHandleIsInvalid of receipt_handle_is_invalid
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : change_message_visibility_request) -> [])
      ~input_serializer:(fun (request : change_message_visibility_request) ->
        Json_serializers.change_message_visibility_request_to_yojson request)
      ~shape_name:"AmazonSQS.ChangeMessageVisibility" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : change_message_visibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : change_message_visibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module ChangeMessageVisibilityBatch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchEntryIdsNotDistinct of batch_entry_ids_not_distinct
    | `EmptyBatchRequest of empty_batch_request
    | `InvalidAddress of invalid_address
    | `InvalidBatchEntryId of invalid_batch_entry_id
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `TooManyEntriesInBatchRequest of too_many_entries_in_batch_request
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : change_message_visibility_batch_request) -> [])
      ~input_serializer:(fun (request : change_message_visibility_batch_request) ->
        Json_serializers.change_message_visibility_batch_request_to_yojson request)
      ~shape_name:"AmazonSQS.ChangeMessageVisibilityBatch" ~service
      ~output_deserializer:Json_deserializers.change_message_visibility_batch_result_of_yojson
      ~error_deserializer

  let request context (request : change_message_visibility_batch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : change_message_visibility_batch_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidAttributeName of invalid_attribute_name
    | `InvalidAttributeValue of invalid_attribute_value
    | `InvalidSecurity of invalid_security
    | `QueueDeletedRecently of queue_deleted_recently
    | `QueueNameExists of queue_name_exists
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_queue_request) -> [])
      ~input_serializer:(fun (request : create_queue_request) ->
        Json_serializers.create_queue_request_to_yojson request)
      ~shape_name:"AmazonSQS.CreateQueue" ~service
      ~output_deserializer:Json_deserializers.create_queue_result_of_yojson ~error_deserializer

  let request context (request : create_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMessage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidIdFormat of invalid_id_format
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `ReceiptHandleIsInvalid of receipt_handle_is_invalid
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_message_request) -> [])
      ~input_serializer:(fun (request : delete_message_request) ->
        Json_serializers.delete_message_request_to_yojson request)
      ~shape_name:"AmazonSQS.DeleteMessage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMessageBatch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchEntryIdsNotDistinct of batch_entry_ids_not_distinct
    | `EmptyBatchRequest of empty_batch_request
    | `InvalidAddress of invalid_address
    | `InvalidBatchEntryId of invalid_batch_entry_id
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `TooManyEntriesInBatchRequest of too_many_entries_in_batch_request
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_message_batch_request) -> [])
      ~input_serializer:(fun (request : delete_message_batch_request) ->
        Json_serializers.delete_message_batch_request_to_yojson request)
      ~shape_name:"AmazonSQS.DeleteMessageBatch" ~service
      ~output_deserializer:Json_deserializers.delete_message_batch_result_of_yojson
      ~error_deserializer

  let request context (request : delete_message_batch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_message_batch_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_queue_request) -> [])
      ~input_serializer:(fun (request : delete_queue_request) ->
        Json_serializers.delete_queue_request_to_yojson request)
      ~shape_name:"AmazonSQS.DeleteQueue" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueueAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidAttributeName of invalid_attribute_name
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_queue_attributes_request) -> [])
      ~input_serializer:(fun (request : get_queue_attributes_request) ->
        Json_serializers.get_queue_attributes_request_to_yojson request)
      ~shape_name:"AmazonSQS.GetQueueAttributes" ~service
      ~output_deserializer:Json_deserializers.get_queue_attributes_result_of_yojson
      ~error_deserializer

  let request context (request : get_queue_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_queue_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueueUrl = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_queue_url_request) -> [])
      ~input_serializer:(fun (request : get_queue_url_request) ->
        Json_serializers.get_queue_url_request_to_yojson request)
      ~shape_name:"AmazonSQS.GetQueueUrl" ~service
      ~output_deserializer:Json_deserializers.get_queue_url_result_of_yojson ~error_deserializer

  let request context (request : get_queue_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_queue_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDeadLetterSourceQueues = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dead_letter_source_queues_request) -> [])
      ~input_serializer:(fun (request : list_dead_letter_source_queues_request) ->
        Json_serializers.list_dead_letter_source_queues_request_to_yojson request)
      ~shape_name:"AmazonSQS.ListDeadLetterSourceQueues" ~service
      ~output_deserializer:Json_deserializers.list_dead_letter_source_queues_result_of_yojson
      ~error_deserializer

  let request context (request : list_dead_letter_source_queues_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dead_letter_source_queues_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dead_letter_source_queues_request)
          (output : list_dead_letter_source_queues_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dead_letter_source_queues_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dead_letter_source_queues_result) =
    match Some output.queue_urls with Some items -> items | None -> []
end

module ListMessageMoveTasks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `RequestThrottled of request_throttled
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_message_move_tasks_request) -> [])
      ~input_serializer:(fun (request : list_message_move_tasks_request) ->
        Json_serializers.list_message_move_tasks_request_to_yojson request)
      ~shape_name:"AmazonSQS.ListMessageMoveTasks" ~service
      ~output_deserializer:Json_deserializers.list_message_move_tasks_result_of_yojson
      ~error_deserializer

  let request context (request : list_message_move_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_message_move_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListQueueTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_queue_tags_request) -> [])
      ~input_serializer:(fun (request : list_queue_tags_request) ->
        Json_serializers.list_queue_tags_request_to_yojson request)
      ~shape_name:"AmazonSQS.ListQueueTags" ~service
      ~output_deserializer:Json_deserializers.list_queue_tags_result_of_yojson ~error_deserializer

  let request context (request : list_queue_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_queue_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListQueues = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_queues_request) -> [])
      ~input_serializer:(fun (request : list_queues_request) ->
        Json_serializers.list_queues_request_to_yojson request)
      ~shape_name:"AmazonSQS.ListQueues" ~service
      ~output_deserializer:Json_deserializers.list_queues_result_of_yojson ~error_deserializer

  let request context (request : list_queues_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_queues_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_queues_request) (output : list_queues_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_queues_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_queues_result) =
    match output.queue_urls with Some items -> items | None -> []
end

module PurgeQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `PurgeQueueInProgress of purge_queue_in_progress
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : purge_queue_request) -> [])
      ~input_serializer:(fun (request : purge_queue_request) ->
        Json_serializers.purge_queue_request_to_yojson request)
      ~shape_name:"AmazonSQS.PurgeQueue" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : purge_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purge_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReceiveMessage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `KmsAccessDenied of kms_access_denied
    | `KmsDisabled of kms_disabled
    | `KmsInvalidKeyUsage of kms_invalid_key_usage
    | `KmsInvalidState of kms_invalid_state
    | `KmsNotFound of kms_not_found
    | `KmsOptInRequired of kms_opt_in_required
    | `KmsThrottled of kms_throttled
    | `OverLimit of over_limit
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : receive_message_request) -> [])
      ~input_serializer:(fun (request : receive_message_request) ->
        Json_serializers.receive_message_request_to_yojson request)
      ~shape_name:"AmazonSQS.ReceiveMessage" ~service
      ~output_deserializer:Json_deserializers.receive_message_result_of_yojson ~error_deserializer

  let request context (request : receive_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : receive_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemovePermission = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_permission_request) -> [])
      ~input_serializer:(fun (request : remove_permission_request) ->
        Json_serializers.remove_permission_request_to_yojson request)
      ~shape_name:"AmazonSQS.RemovePermission" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendMessage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidMessageContents of invalid_message_contents
    | `InvalidSecurity of invalid_security
    | `KmsAccessDenied of kms_access_denied
    | `KmsDisabled of kms_disabled
    | `KmsInvalidKeyUsage of kms_invalid_key_usage
    | `KmsInvalidState of kms_invalid_state
    | `KmsNotFound of kms_not_found
    | `KmsOptInRequired of kms_opt_in_required
    | `KmsThrottled of kms_throttled
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_message_request) -> [])
      ~input_serializer:(fun (request : send_message_request) ->
        Json_serializers.send_message_request_to_yojson request)
      ~shape_name:"AmazonSQS.SendMessage" ~service
      ~output_deserializer:Json_deserializers.send_message_result_of_yojson ~error_deserializer

  let request context (request : send_message_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_message_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendMessageBatch = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchEntryIdsNotDistinct of batch_entry_ids_not_distinct
    | `BatchRequestTooLong of batch_request_too_long
    | `EmptyBatchRequest of empty_batch_request
    | `InvalidAddress of invalid_address
    | `InvalidBatchEntryId of invalid_batch_entry_id
    | `InvalidSecurity of invalid_security
    | `KmsAccessDenied of kms_access_denied
    | `KmsDisabled of kms_disabled
    | `KmsInvalidKeyUsage of kms_invalid_key_usage
    | `KmsInvalidState of kms_invalid_state
    | `KmsNotFound of kms_not_found
    | `KmsOptInRequired of kms_opt_in_required
    | `KmsThrottled of kms_throttled
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `TooManyEntriesInBatchRequest of too_many_entries_in_batch_request
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_message_batch_request) -> [])
      ~input_serializer:(fun (request : send_message_batch_request) ->
        Json_serializers.send_message_batch_request_to_yojson request)
      ~shape_name:"AmazonSQS.SendMessageBatch" ~service
      ~output_deserializer:Json_deserializers.send_message_batch_result_of_yojson
      ~error_deserializer

  let request context (request : send_message_batch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_message_batch_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetQueueAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidAttributeName of invalid_attribute_name
    | `InvalidAttributeValue of invalid_attribute_value
    | `InvalidSecurity of invalid_security
    | `OverLimit of over_limit
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_queue_attributes_request) -> [])
      ~input_serializer:(fun (request : set_queue_attributes_request) ->
        Json_serializers.set_queue_attributes_request_to_yojson request)
      ~shape_name:"AmazonSQS.SetQueueAttributes" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_queue_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_queue_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMessageMoveTask = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `RequestThrottled of request_throttled
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_message_move_task_request) -> [])
      ~input_serializer:(fun (request : start_message_move_task_request) ->
        Json_serializers.start_message_move_task_request_to_yojson request)
      ~shape_name:"AmazonSQS.StartMessageMoveTask" ~service
      ~output_deserializer:Json_deserializers.start_message_move_task_result_of_yojson
      ~error_deserializer

  let request context (request : start_message_move_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_message_move_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_queue_request) -> [])
      ~input_serializer:(fun (request : tag_queue_request) ->
        Json_serializers.tag_queue_request_to_yojson request)
      ~shape_name:"AmazonSQS.TagQueue" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagQueue = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddress of invalid_address
    | `InvalidSecurity of invalid_security
    | `QueueDoesNotExist of queue_does_not_exist
    | `RequestThrottled of request_throttled
    | `UnsupportedOperation of unsupported_operation ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_queue_request) -> [])
      ~input_serializer:(fun (request : untag_queue_request) ->
        Json_serializers.untag_queue_request_to_yojson request)
      ~shape_name:"AmazonSQS.UntagQueue" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_queue_request) =
    Smaws_Lib.Direct.call context operation request
end
