open Smaws_Lib.Json.SerializeHelpers
open Types

let natural_integer_object_to_yojson = int_to_yojson
let stream_ar_n_to_yojson = string_to_yojson
let stream_name_to_yojson = string_to_yojson
let stream_id_to_yojson = string_to_yojson

let update_stream_warm_throughput_input_to_yojson (x : update_stream_warm_throughput_input) =
  assoc_to_yojson
    [
      ("WarmThroughputMiBps", Some (natural_integer_object_to_yojson x.warm_throughput_mi_bps));
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
    ]

let stream_mode_to_yojson (x : stream_mode) =
  match x with
  | ON_DEMAND -> `String "ON_DEMAND"
  | PROVISIONED -> `String "PROVISIONED"
  | Unknown_value v -> `String v

let stream_mode_details_to_yojson (x : stream_mode_details) =
  assoc_to_yojson [ ("StreamMode", Some (stream_mode_to_yojson x.stream_mode)) ]

let update_stream_mode_input_to_yojson (x : update_stream_mode_input) =
  assoc_to_yojson
    [
      ( "WarmThroughputMiBps",
        option_to_yojson natural_integer_object_to_yojson x.warm_throughput_mi_bps );
      ("StreamModeDetails", Some (stream_mode_details_to_yojson x.stream_mode_details));
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", Some (stream_ar_n_to_yojson x.stream_ar_n));
    ]

let positive_integer_object_to_yojson = int_to_yojson

let scaling_type_to_yojson (x : scaling_type) =
  match x with UNIFORM_SCALING -> `String "UNIFORM_SCALING" | Unknown_value v -> `String v

let update_shard_count_input_to_yojson (x : update_shard_count_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("ScalingType", Some (scaling_type_to_yojson x.scaling_type));
      ("TargetShardCount", Some (positive_integer_object_to_yojson x.target_shard_count));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let max_record_size_in_ki_b_to_yojson = int_to_yojson

let update_max_record_size_input_to_yojson (x : update_max_record_size_input) =
  assoc_to_yojson
    [
      ("MaxRecordSizeInKiB", Some (max_record_size_in_ki_b_to_yojson x.max_record_size_in_ki_b));
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
    ]

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let minimum_throughput_billing_commitment_input_status_to_yojson
    (x : minimum_throughput_billing_commitment_input_status) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let minimum_throughput_billing_commitment_input_to_yojson
    (x : minimum_throughput_billing_commitment_input) =
  assoc_to_yojson
    [ ("Status", Some (minimum_throughput_billing_commitment_input_status_to_yojson x.status)) ]

let update_account_settings_input_to_yojson (x : update_account_settings_input) =
  assoc_to_yojson
    [
      ( "MinimumThroughputBillingCommitment",
        Some
          (minimum_throughput_billing_commitment_input_to_yojson
             x.minimum_throughput_billing_commitment) );
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree
let resource_ar_n_to_yojson = string_to_yojson

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
    ]

let tag_value_to_yojson = string_to_yojson
let tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
      ("Tags", Some (tag_map_to_yojson x.tags));
    ]

let sequence_number_to_yojson = string_to_yojson
let data_to_yojson = blob_to_yojson
let partition_key_to_yojson = string_to_yojson

let encryption_type_to_yojson (x : encryption_type) =
  match x with KMS -> `String "KMS" | NONE -> `String "NONE" | Unknown_value v -> `String v

let shard_id_to_yojson = string_to_yojson
let hash_key_to_yojson = string_to_yojson
let consumer_ar_n_to_yojson = string_to_yojson

let shard_iterator_type_to_yojson (x : shard_iterator_type) =
  match x with
  | AT_TIMESTAMP -> `String "AT_TIMESTAMP"
  | LATEST -> `String "LATEST"
  | TRIM_HORIZON -> `String "TRIM_HORIZON"
  | AFTER_SEQUENCE_NUMBER -> `String "AFTER_SEQUENCE_NUMBER"
  | AT_SEQUENCE_NUMBER -> `String "AT_SEQUENCE_NUMBER"
  | Unknown_value v -> `String v

let starting_position_to_yojson (x : starting_position) =
  assoc_to_yojson
    [
      ("Timestamp", option_to_yojson timestamp_to_yojson x.timestamp);
      ("SequenceNumber", option_to_yojson sequence_number_to_yojson x.sequence_number);
      ("Type", Some (shard_iterator_type_to_yojson x.type_));
    ]

let subscribe_to_shard_input_to_yojson (x : subscribe_to_shard_input) =
  assoc_to_yojson
    [
      ("StartingPosition", Some (starting_position_to_yojson x.starting_position));
      ("ShardId", Some (shard_id_to_yojson x.shard_id));
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ConsumerARN", Some (consumer_ar_n_to_yojson x.consumer_ar_n));
    ]

let retention_period_hours_to_yojson = int_to_yojson

let metrics_name_to_yojson (x : metrics_name) =
  match x with
  | ALL -> `String "ALL"
  | ITERATOR_AGE_MILLISECONDS -> `String "IteratorAgeMilliseconds"
  | READ_PROVISIONED_THROUGHPUT_EXCEEDED -> `String "ReadProvisionedThroughputExceeded"
  | WRITE_PROVISIONED_THROUGHPUT_EXCEEDED -> `String "WriteProvisionedThroughputExceeded"
  | OUTGOING_RECORDS -> `String "OutgoingRecords"
  | OUTGOING_BYTES -> `String "OutgoingBytes"
  | INCOMING_RECORDS -> `String "IncomingRecords"
  | INCOMING_BYTES -> `String "IncomingBytes"
  | Unknown_value v -> `String v

let metrics_name_list_to_yojson tree = list_to_yojson metrics_name_to_yojson tree
let key_id_to_yojson = string_to_yojson
let boolean_object_to_yojson = bool_to_yojson

let stop_stream_encryption_input_to_yojson (x : stop_stream_encryption_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("KeyId", Some (key_id_to_yojson x.key_id));
      ("EncryptionType", Some (encryption_type_to_yojson x.encryption_type));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let start_stream_encryption_input_to_yojson (x : start_stream_encryption_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("KeyId", Some (key_id_to_yojson x.key_id));
      ("EncryptionType", Some (encryption_type_to_yojson x.encryption_type));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let split_shard_input_to_yojson (x : split_shard_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("NewStartingHashKey", Some (hash_key_to_yojson x.new_starting_hash_key));
      ("ShardToSplit", Some (shard_id_to_yojson x.shard_to_split));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let shard_iterator_to_yojson = string_to_yojson

let shard_filter_type_to_yojson (x : shard_filter_type) =
  match x with
  | FROM_TIMESTAMP -> `String "FROM_TIMESTAMP"
  | AT_TIMESTAMP -> `String "AT_TIMESTAMP"
  | AT_LATEST -> `String "AT_LATEST"
  | FROM_TRIM_HORIZON -> `String "FROM_TRIM_HORIZON"
  | AT_TRIM_HORIZON -> `String "AT_TRIM_HORIZON"
  | AFTER_SHARD_ID -> `String "AFTER_SHARD_ID"
  | Unknown_value v -> `String v

let shard_filter_to_yojson (x : shard_filter) =
  assoc_to_yojson
    [
      ("Timestamp", option_to_yojson timestamp_to_yojson x.timestamp);
      ("ShardId", option_to_yojson shard_id_to_yojson x.shard_id);
      ("Type", Some (shard_filter_type_to_yojson x.type_));
    ]

let remove_tags_from_stream_input_to_yojson (x : remove_tags_from_stream_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let consumer_name_to_yojson = string_to_yojson

let register_stream_consumer_input_to_yojson (x : register_stream_consumer_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ConsumerName", Some (consumer_name_to_yojson x.consumer_name));
      ("StreamARN", Some (stream_ar_n_to_yojson x.stream_ar_n));
    ]

let policy_to_yojson = string_to_yojson

let put_resource_policy_input_to_yojson (x : put_resource_policy_input) =
  assoc_to_yojson
    [
      ("Policy", Some (policy_to_yojson x.policy));
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let put_records_request_entry_to_yojson (x : put_records_request_entry) =
  assoc_to_yojson
    [
      ("PartitionKey", Some (partition_key_to_yojson x.partition_key));
      ("ExplicitHashKey", option_to_yojson hash_key_to_yojson x.explicit_hash_key);
      ("Data", Some (data_to_yojson x.data));
    ]

let put_records_request_entry_list_to_yojson tree =
  list_to_yojson put_records_request_entry_to_yojson tree

let put_records_input_to_yojson (x : put_records_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
      ("Records", Some (put_records_request_entry_list_to_yojson x.records));
    ]

let put_record_input_to_yojson (x : put_record_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ( "SequenceNumberForOrdering",
        option_to_yojson sequence_number_to_yojson x.sequence_number_for_ordering );
      ("ExplicitHashKey", option_to_yojson hash_key_to_yojson x.explicit_hash_key);
      ("PartitionKey", Some (partition_key_to_yojson x.partition_key));
      ("Data", Some (data_to_yojson x.data));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let next_token_to_yojson = string_to_yojson

let merge_shards_input_to_yojson (x : merge_shards_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("AdjacentShardToMerge", Some (shard_id_to_yojson x.adjacent_shard_to_merge));
      ("ShardToMerge", Some (shard_id_to_yojson x.shard_to_merge));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let list_tags_for_stream_input_limit_to_yojson = int_to_yojson

let list_tags_for_stream_input_to_yojson (x : list_tags_for_stream_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("Limit", option_to_yojson list_tags_for_stream_input_limit_to_yojson x.limit);
      ("ExclusiveStartTagKey", option_to_yojson tag_key_to_yojson x.exclusive_start_tag_key);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let list_streams_input_limit_to_yojson = int_to_yojson

let list_streams_input_to_yojson (x : list_streams_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "ExclusiveStartStreamName",
        option_to_yojson stream_name_to_yojson x.exclusive_start_stream_name );
      ("Limit", option_to_yojson list_streams_input_limit_to_yojson x.limit);
    ]

let list_stream_consumers_input_limit_to_yojson = int_to_yojson

let list_stream_consumers_input_to_yojson (x : list_stream_consumers_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamCreationTimestamp", option_to_yojson timestamp_to_yojson x.stream_creation_timestamp);
      ("MaxResults", option_to_yojson list_stream_consumers_input_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("StreamARN", Some (stream_ar_n_to_yojson x.stream_ar_n));
    ]

let list_shards_input_limit_to_yojson = int_to_yojson

let list_shards_input_to_yojson (x : list_shards_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("ShardFilter", option_to_yojson shard_filter_to_yojson x.shard_filter);
      ("StreamCreationTimestamp", option_to_yojson timestamp_to_yojson x.stream_creation_timestamp);
      ("MaxResults", option_to_yojson list_shards_input_limit_to_yojson x.max_results);
      ("ExclusiveStartShardId", option_to_yojson shard_id_to_yojson x.exclusive_start_shard_id);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let increase_stream_retention_period_input_to_yojson (x : increase_stream_retention_period_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("RetentionPeriodHours", Some (retention_period_hours_to_yojson x.retention_period_hours));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let get_shard_iterator_input_to_yojson (x : get_shard_iterator_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("Timestamp", option_to_yojson timestamp_to_yojson x.timestamp);
      ( "StartingSequenceNumber",
        option_to_yojson sequence_number_to_yojson x.starting_sequence_number );
      ("ShardIteratorType", Some (shard_iterator_type_to_yojson x.shard_iterator_type));
      ("ShardId", Some (shard_id_to_yojson x.shard_id));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let get_resource_policy_input_to_yojson (x : get_resource_policy_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let get_records_input_limit_to_yojson = int_to_yojson

let get_records_input_to_yojson (x : get_records_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("Limit", option_to_yojson get_records_input_limit_to_yojson x.limit);
      ("ShardIterator", Some (shard_iterator_to_yojson x.shard_iterator));
    ]

let enable_enhanced_monitoring_input_to_yojson (x : enable_enhanced_monitoring_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("ShardLevelMetrics", Some (metrics_name_list_to_yojson x.shard_level_metrics));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let disable_enhanced_monitoring_input_to_yojson (x : disable_enhanced_monitoring_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("ShardLevelMetrics", Some (metrics_name_list_to_yojson x.shard_level_metrics));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let describe_stream_summary_input_to_yojson (x : describe_stream_summary_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let describe_stream_consumer_input_to_yojson (x : describe_stream_consumer_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ConsumerARN", option_to_yojson consumer_ar_n_to_yojson x.consumer_ar_n);
      ("ConsumerName", option_to_yojson consumer_name_to_yojson x.consumer_name);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
    ]

let describe_stream_input_limit_to_yojson = int_to_yojson

let describe_stream_input_to_yojson (x : describe_stream_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("ExclusiveStartShardId", option_to_yojson shard_id_to_yojson x.exclusive_start_shard_id);
      ("Limit", option_to_yojson describe_stream_input_limit_to_yojson x.limit);
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let describe_limits_input_to_yojson = unit_to_yojson
let describe_account_settings_input_to_yojson = unit_to_yojson

let deregister_stream_consumer_input_to_yojson (x : deregister_stream_consumer_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ConsumerARN", option_to_yojson consumer_ar_n_to_yojson x.consumer_ar_n);
      ("ConsumerName", option_to_yojson consumer_name_to_yojson x.consumer_name);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
    ]

let delete_stream_input_to_yojson (x : delete_stream_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ( "EnforceConsumerDeletion",
        option_to_yojson boolean_object_to_yojson x.enforce_consumer_deletion );
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let delete_resource_policy_input_to_yojson (x : delete_resource_policy_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let decrease_stream_retention_period_input_to_yojson (x : decrease_stream_retention_period_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("RetentionPeriodHours", Some (retention_period_hours_to_yojson x.retention_period_hours));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]

let create_stream_input_to_yojson (x : create_stream_input) =
  assoc_to_yojson
    [
      ( "MaxRecordSizeInKiB",
        option_to_yojson max_record_size_in_ki_b_to_yojson x.max_record_size_in_ki_b );
      ( "WarmThroughputMiBps",
        option_to_yojson natural_integer_object_to_yojson x.warm_throughput_mi_bps );
      ("Tags", option_to_yojson tag_map_to_yojson x.tags);
      ("StreamModeDetails", option_to_yojson stream_mode_details_to_yojson x.stream_mode_details);
      ("ShardCount", option_to_yojson positive_integer_object_to_yojson x.shard_count);
      ("StreamName", Some (stream_name_to_yojson x.stream_name));
    ]

let add_tags_to_stream_input_to_yojson (x : add_tags_to_stream_input) =
  assoc_to_yojson
    [
      ("StreamId", option_to_yojson stream_id_to_yojson x.stream_id);
      ("StreamARN", option_to_yojson stream_ar_n_to_yojson x.stream_ar_n);
      ("Tags", Some (tag_map_to_yojson x.tags));
      ("StreamName", option_to_yojson stream_name_to_yojson x.stream_name);
    ]
