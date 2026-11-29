open Smaws_Lib.Json.SerializeHelpers
open Types

let table_name_to_yojson = string_to_yojson
let stream_arn_to_yojson = string_to_yojson
let keyspace_name_to_yojson = string_to_yojson
let stream_arn_token_to_yojson = string_to_yojson

let shard_iterator_type_to_yojson (x : shard_iterator_type) =
  match x with
  | AFTER_SEQUENCE_NUMBER -> `String "AFTER_SEQUENCE_NUMBER"
  | AT_SEQUENCE_NUMBER -> `String "AT_SEQUENCE_NUMBER"
  | LATEST -> `String "LATEST"
  | TRIM_HORIZON -> `String "TRIM_HORIZON"
  | Unknown_value v -> `String v

let shard_iterator_to_yojson = string_to_yojson
let shard_id_token_to_yojson = string_to_yojson
let shard_id_to_yojson = string_to_yojson

let shard_filter_type_to_yojson (x : shard_filter_type) =
  match x with CHILD_SHARDS -> `String "CHILD_SHARDS" | Unknown_value v -> `String v

let shard_filter_to_yojson (x : shard_filter) =
  assoc_to_yojson
    [
      ("shardId", option_to_yojson shard_id_to_yojson x.shard_id);
      ("type", option_to_yojson shard_filter_type_to_yojson x.type_);
    ]

let sequence_number_to_yojson = string_to_yojson

let list_streams_input_to_yojson (x : list_streams_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson stream_arn_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("tableName", option_to_yojson table_name_to_yojson x.table_name);
      ("keyspaceName", option_to_yojson keyspace_name_to_yojson x.keyspace_name);
    ]

let get_stream_input_to_yojson (x : get_stream_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson shard_id_token_to_yojson x.next_token);
      ("shardFilter", option_to_yojson shard_filter_to_yojson x.shard_filter);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("streamArn", Some (stream_arn_to_yojson x.stream_arn));
    ]

let get_shard_iterator_input_to_yojson (x : get_shard_iterator_input) =
  assoc_to_yojson
    [
      ("sequenceNumber", option_to_yojson sequence_number_to_yojson x.sequence_number);
      ("shardIteratorType", Some (shard_iterator_type_to_yojson x.shard_iterator_type));
      ("shardId", Some (shard_id_to_yojson x.shard_id));
      ("streamArn", Some (stream_arn_to_yojson x.stream_arn));
    ]

let get_records_input_to_yojson (x : get_records_input) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("shardIterator", Some (shard_iterator_to_yojson x.shard_iterator));
    ]
