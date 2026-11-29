open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_queue_request_to_yojson (x : untag_queue_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let token_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_queue_request_to_yojson (x : tag_queue_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_map_to_yojson x.tags)); ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let string_list_to_yojson tree = list_to_yojson string__to_yojson tree
let nullable_integer_to_yojson = int_to_yojson

let start_message_move_task_request_to_yojson (x : start_message_move_task_request) =
  assoc_to_yojson
    [
      ( "MaxNumberOfMessagesPerSecond",
        option_to_yojson nullable_integer_to_yojson x.max_number_of_messages_per_second );
      ("DestinationArn", option_to_yojson string__to_yojson x.destination_arn);
      ("SourceArn", Some (string__to_yojson x.source_arn));
    ]

let queue_attribute_name_to_yojson (x : queue_attribute_name) =
  match x with
  | SqsManagedSseEnabled -> `String "SqsManagedSseEnabled"
  | RedriveAllowPolicy -> `String "RedriveAllowPolicy"
  | FifoThroughputLimit -> `String "FifoThroughputLimit"
  | DeduplicationScope -> `String "DeduplicationScope"
  | KmsDataKeyReusePeriodSeconds -> `String "KmsDataKeyReusePeriodSeconds"
  | KmsMasterKeyId -> `String "KmsMasterKeyId"
  | ContentBasedDeduplication -> `String "ContentBasedDeduplication"
  | FifoQueue -> `String "FifoQueue"
  | RedrivePolicy -> `String "RedrivePolicy"
  | ReceiveMessageWaitTimeSeconds -> `String "ReceiveMessageWaitTimeSeconds"
  | DelaySeconds -> `String "DelaySeconds"
  | ApproximateNumberOfMessagesDelayed -> `String "ApproximateNumberOfMessagesDelayed"
  | QueueArn -> `String "QueueArn"
  | LastModifiedTimestamp -> `String "LastModifiedTimestamp"
  | CreatedTimestamp -> `String "CreatedTimestamp"
  | ApproximateNumberOfMessagesNotVisible -> `String "ApproximateNumberOfMessagesNotVisible"
  | ApproximateNumberOfMessages -> `String "ApproximateNumberOfMessages"
  | MessageRetentionPeriod -> `String "MessageRetentionPeriod"
  | MaximumMessageSize -> `String "MaximumMessageSize"
  | VisibilityTimeout -> `String "VisibilityTimeout"
  | Policy -> `String "Policy"
  | All -> `String "All"
  | Unknown_value v -> `String v

let queue_attribute_map_to_yojson tree =
  map_to_yojson queue_attribute_name_to_yojson string__to_yojson tree

let set_queue_attributes_request_to_yojson (x : set_queue_attributes_request) =
  assoc_to_yojson
    [
      ("Attributes", Some (queue_attribute_map_to_yojson x.attributes));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let binary_to_yojson = blob_to_yojson
let binary_list_to_yojson tree = list_to_yojson binary_to_yojson tree

let message_attribute_value_to_yojson (x : message_attribute_value) =
  assoc_to_yojson
    [
      ("DataType", Some (string__to_yojson x.data_type));
      ("BinaryListValues", option_to_yojson binary_list_to_yojson x.binary_list_values);
      ("StringListValues", option_to_yojson string_list_to_yojson x.string_list_values);
      ("BinaryValue", option_to_yojson binary_to_yojson x.binary_value);
      ("StringValue", option_to_yojson string__to_yojson x.string_value);
    ]

let message_body_attribute_map_to_yojson tree =
  map_to_yojson string__to_yojson message_attribute_value_to_yojson tree

let message_system_attribute_value_to_yojson (x : message_system_attribute_value) =
  assoc_to_yojson
    [
      ("DataType", Some (string__to_yojson x.data_type));
      ("BinaryListValues", option_to_yojson binary_list_to_yojson x.binary_list_values);
      ("StringListValues", option_to_yojson string_list_to_yojson x.string_list_values);
      ("BinaryValue", option_to_yojson binary_to_yojson x.binary_value);
      ("StringValue", option_to_yojson string__to_yojson x.string_value);
    ]

let message_system_attribute_name_for_sends_to_yojson (x : message_system_attribute_name_for_sends)
    =
  match x with AWSTraceHeader -> `String "AWSTraceHeader" | Unknown_value v -> `String v

let message_body_system_attribute_map_to_yojson tree =
  map_to_yojson message_system_attribute_name_for_sends_to_yojson
    message_system_attribute_value_to_yojson tree

let send_message_request_to_yojson (x : send_message_request) =
  assoc_to_yojson
    [
      ("MessageGroupId", option_to_yojson string__to_yojson x.message_group_id);
      ("MessageDeduplicationId", option_to_yojson string__to_yojson x.message_deduplication_id);
      ( "MessageSystemAttributes",
        option_to_yojson message_body_system_attribute_map_to_yojson x.message_system_attributes );
      ( "MessageAttributes",
        option_to_yojson message_body_attribute_map_to_yojson x.message_attributes );
      ("DelaySeconds", option_to_yojson nullable_integer_to_yojson x.delay_seconds);
      ("MessageBody", Some (string__to_yojson x.message_body));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let send_message_batch_request_entry_to_yojson (x : send_message_batch_request_entry) =
  assoc_to_yojson
    [
      ("MessageGroupId", option_to_yojson string__to_yojson x.message_group_id);
      ("MessageDeduplicationId", option_to_yojson string__to_yojson x.message_deduplication_id);
      ( "MessageSystemAttributes",
        option_to_yojson message_body_system_attribute_map_to_yojson x.message_system_attributes );
      ( "MessageAttributes",
        option_to_yojson message_body_attribute_map_to_yojson x.message_attributes );
      ("DelaySeconds", option_to_yojson nullable_integer_to_yojson x.delay_seconds);
      ("MessageBody", Some (string__to_yojson x.message_body));
      ("Id", Some (string__to_yojson x.id));
    ]

let send_message_batch_request_entry_list_to_yojson tree =
  list_to_yojson send_message_batch_request_entry_to_yojson tree

let send_message_batch_request_to_yojson (x : send_message_batch_request) =
  assoc_to_yojson
    [
      ("Entries", Some (send_message_batch_request_entry_list_to_yojson x.entries));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let remove_permission_request_to_yojson (x : remove_permission_request) =
  assoc_to_yojson
    [
      ("Label", Some (string__to_yojson x.label)); ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let message_system_attribute_name_to_yojson (x : message_system_attribute_name) =
  match x with
  | DeadLetterQueueSourceArn -> `String "DeadLetterQueueSourceArn"
  | AWSTraceHeader -> `String "AWSTraceHeader"
  | MessageGroupId -> `String "MessageGroupId"
  | MessageDeduplicationId -> `String "MessageDeduplicationId"
  | SequenceNumber -> `String "SequenceNumber"
  | ApproximateFirstReceiveTimestamp -> `String "ApproximateFirstReceiveTimestamp"
  | ApproximateReceiveCount -> `String "ApproximateReceiveCount"
  | SentTimestamp -> `String "SentTimestamp"
  | SenderId -> `String "SenderId"
  | All -> `String "All"
  | Unknown_value v -> `String v

let attribute_name_list_to_yojson tree = list_to_yojson queue_attribute_name_to_yojson tree

let message_system_attribute_list_to_yojson tree =
  list_to_yojson message_system_attribute_name_to_yojson tree

let message_attribute_name_to_yojson = string_to_yojson

let message_attribute_name_list_to_yojson tree =
  list_to_yojson message_attribute_name_to_yojson tree

let receive_message_request_to_yojson (x : receive_message_request) =
  assoc_to_yojson
    [
      ("ReceiveRequestAttemptId", option_to_yojson string__to_yojson x.receive_request_attempt_id);
      ("WaitTimeSeconds", option_to_yojson nullable_integer_to_yojson x.wait_time_seconds);
      ("VisibilityTimeout", option_to_yojson nullable_integer_to_yojson x.visibility_timeout);
      ("MaxNumberOfMessages", option_to_yojson nullable_integer_to_yojson x.max_number_of_messages);
      ( "MessageAttributeNames",
        option_to_yojson message_attribute_name_list_to_yojson x.message_attribute_names );
      ( "MessageSystemAttributeNames",
        option_to_yojson message_system_attribute_list_to_yojson x.message_system_attribute_names );
      ("AttributeNames", option_to_yojson attribute_name_list_to_yojson x.attribute_names);
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let purge_queue_request_to_yojson (x : purge_queue_request) =
  assoc_to_yojson [ ("QueueUrl", Some (string__to_yojson x.queue_url)) ]

let boxed_integer_to_yojson = int_to_yojson

let list_queues_request_to_yojson (x : list_queues_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson boxed_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("QueueNamePrefix", option_to_yojson string__to_yojson x.queue_name_prefix);
    ]

let list_queue_tags_request_to_yojson (x : list_queue_tags_request) =
  assoc_to_yojson [ ("QueueUrl", Some (string__to_yojson x.queue_url)) ]

let list_message_move_tasks_request_to_yojson (x : list_message_move_tasks_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson nullable_integer_to_yojson x.max_results);
      ("SourceArn", Some (string__to_yojson x.source_arn));
    ]

let list_dead_letter_source_queues_request_to_yojson (x : list_dead_letter_source_queues_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson boxed_integer_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let get_queue_url_request_to_yojson (x : get_queue_url_request) =
  assoc_to_yojson
    [
      ("QueueOwnerAWSAccountId", option_to_yojson string__to_yojson x.queue_owner_aws_account_id);
      ("QueueName", Some (string__to_yojson x.queue_name));
    ]

let get_queue_attributes_request_to_yojson (x : get_queue_attributes_request) =
  assoc_to_yojson
    [
      ("AttributeNames", option_to_yojson attribute_name_list_to_yojson x.attribute_names);
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let delete_queue_request_to_yojson (x : delete_queue_request) =
  assoc_to_yojson [ ("QueueUrl", Some (string__to_yojson x.queue_url)) ]

let delete_message_request_to_yojson (x : delete_message_request) =
  assoc_to_yojson
    [
      ("ReceiptHandle", Some (string__to_yojson x.receipt_handle));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let delete_message_batch_request_entry_to_yojson (x : delete_message_batch_request_entry) =
  assoc_to_yojson
    [
      ("ReceiptHandle", Some (string__to_yojson x.receipt_handle));
      ("Id", Some (string__to_yojson x.id));
    ]

let delete_message_batch_request_entry_list_to_yojson tree =
  list_to_yojson delete_message_batch_request_entry_to_yojson tree

let delete_message_batch_request_to_yojson (x : delete_message_batch_request) =
  assoc_to_yojson
    [
      ("Entries", Some (delete_message_batch_request_entry_list_to_yojson x.entries));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let create_queue_request_to_yojson (x : create_queue_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_map_to_yojson x.tags);
      ("Attributes", option_to_yojson queue_attribute_map_to_yojson x.attributes);
      ("QueueName", Some (string__to_yojson x.queue_name));
    ]

let change_message_visibility_request_to_yojson (x : change_message_visibility_request) =
  assoc_to_yojson
    [
      ("VisibilityTimeout", Some (nullable_integer_to_yojson x.visibility_timeout));
      ("ReceiptHandle", Some (string__to_yojson x.receipt_handle));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let change_message_visibility_batch_request_entry_to_yojson
    (x : change_message_visibility_batch_request_entry) =
  assoc_to_yojson
    [
      ("VisibilityTimeout", option_to_yojson nullable_integer_to_yojson x.visibility_timeout);
      ("ReceiptHandle", Some (string__to_yojson x.receipt_handle));
      ("Id", Some (string__to_yojson x.id));
    ]

let change_message_visibility_batch_request_entry_list_to_yojson tree =
  list_to_yojson change_message_visibility_batch_request_entry_to_yojson tree

let change_message_visibility_batch_request_to_yojson (x : change_message_visibility_batch_request)
    =
  assoc_to_yojson
    [
      ("Entries", Some (change_message_visibility_batch_request_entry_list_to_yojson x.entries));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]

let cancel_message_move_task_request_to_yojson (x : cancel_message_move_task_request) =
  assoc_to_yojson [ ("TaskHandle", Some (string__to_yojson x.task_handle)) ]

let aws_account_id_list_to_yojson tree = list_to_yojson string__to_yojson tree
let action_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let add_permission_request_to_yojson (x : add_permission_request) =
  assoc_to_yojson
    [
      ("Actions", Some (action_name_list_to_yojson x.actions));
      ("AWSAccountIds", Some (aws_account_id_list_to_yojson x.aws_account_ids));
      ("Label", Some (string__to_yojson x.label));
      ("QueueUrl", Some (string__to_yojson x.queue_url));
    ]
