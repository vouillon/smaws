open Smaws_Lib.Json.SerializeHelpers
open Types

let table_name_to_yojson = string_to_yojson
let sequence_number_to_yojson = string_to_yojson
let stream_arn_to_yojson = string_to_yojson
let shard_id_to_yojson = string_to_yojson

let shard_iterator_type_to_yojson (x : shard_iterator_type) =
  match x with
  | AFTER_SEQUENCE_NUMBER -> `String "AFTER_SEQUENCE_NUMBER"
  | AT_SEQUENCE_NUMBER -> `String "AT_SEQUENCE_NUMBER"
  | LATEST -> `String "LATEST"
  | TRIM_HORIZON -> `String "TRIM_HORIZON"
  | Unknown_value v -> `String v

let shard_iterator_to_yojson = string_to_yojson

let shard_filter_type_to_yojson (x : shard_filter_type) =
  match x with CHILD_SHARDS -> `String "CHILD_SHARDS" | Unknown_value v -> `String v

let shard_filter_to_yojson (x : shard_filter) =
  assoc_to_yojson
    [
      ("ShardId", option_to_yojson shard_id_to_yojson x.shard_id);
      ("Type", option_to_yojson shard_filter_type_to_yojson x.type_);
    ]

let positive_integer_object_to_yojson = int_to_yojson

let list_streams_input_to_yojson (x : list_streams_input) =
  assoc_to_yojson
    [
      ("ExclusiveStartStreamArn", option_to_yojson stream_arn_to_yojson x.exclusive_start_stream_arn);
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ("TableName", option_to_yojson table_name_to_yojson x.table_name);
    ]

let get_shard_iterator_input_to_yojson (x : get_shard_iterator_input) =
  assoc_to_yojson
    [
      ("SequenceNumber", option_to_yojson sequence_number_to_yojson x.sequence_number);
      ("ShardIteratorType", Some (shard_iterator_type_to_yojson x.shard_iterator_type));
      ("ShardId", Some (shard_id_to_yojson x.shard_id));
      ("StreamArn", Some (stream_arn_to_yojson x.stream_arn));
    ]

let get_records_input_to_yojson (x : get_records_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ("ShardIterator", Some (shard_iterator_to_yojson x.shard_iterator));
    ]

let describe_stream_input_to_yojson (x : describe_stream_input) =
  assoc_to_yojson
    [
      ("ShardFilter", option_to_yojson shard_filter_to_yojson x.shard_filter);
      ("ExclusiveStartShardId", option_to_yojson shard_id_to_yojson x.exclusive_start_shard_id);
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ("StreamArn", Some (stream_arn_to_yojson x.stream_arn));
    ]
