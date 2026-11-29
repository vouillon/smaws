open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ExpiredIteratorException of expired_iterator_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TrimmedDataAccessException of trimmed_data_access_exception ]

  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.dynamodbstreams#InternalServerError"
    | `ResourceNotFoundException _ -> "com.amazonaws.dynamodbstreams#ResourceNotFoundException"
    | `ExpiredIteratorException _ -> "com.amazonaws.dynamodbstreams#ExpiredIteratorException"
    | `LimitExceededException _ -> "com.amazonaws.dynamodbstreams#LimitExceededException"
    | `TrimmedDataAccessException _ -> "com.amazonaws.dynamodbstreams#TrimmedDataAccessException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ExpiredIteratorException" ->
          `ExpiredIteratorException
            (Json_deserializers.expired_iterator_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TrimmedDataAccessException" ->
          `TrimmedDataAccessException
            (Json_deserializers.trimmed_data_access_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module DescribeStream = struct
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
      ~endpoint_params:(fun (_ : describe_stream_input) -> [])
      ~input_serializer:(fun (request : describe_stream_input) ->
        Json_serializers.describe_stream_input_to_yojson request)
      ~shape_name:"DynamoDBStreams_20120810.DescribeStream" ~service
      ~output_deserializer:Json_deserializers.describe_stream_output_of_yojson ~error_deserializer

  let request context (request : describe_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRecords = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExpiredIteratorException of expired_iterator_exception
    | `InternalServerError of internal_server_error
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TrimmedDataAccessException of trimmed_data_access_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_records_input) -> [])
      ~input_serializer:(fun (request : get_records_input) ->
        Json_serializers.get_records_input_to_yojson request)
      ~shape_name:"DynamoDBStreams_20120810.GetRecords" ~service
      ~output_deserializer:Json_deserializers.get_records_output_of_yojson ~error_deserializer

  let request context (request : get_records_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_records_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetShardIterator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `TrimmedDataAccessException of trimmed_data_access_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_shard_iterator_input) -> [])
      ~input_serializer:(fun (request : get_shard_iterator_input) ->
        Json_serializers.get_shard_iterator_input_to_yojson request)
      ~shape_name:"DynamoDBStreams_20120810.GetShardIterator" ~service
      ~output_deserializer:Json_deserializers.get_shard_iterator_output_of_yojson
      ~error_deserializer

  let request context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStreams = struct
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
      ~endpoint_params:(fun (_ : list_streams_input) -> [])
      ~input_serializer:(fun (request : list_streams_input) ->
        Json_serializers.list_streams_input_to_yojson request)
      ~shape_name:"DynamoDBStreams_20120810.ListStreams" ~service
      ~output_deserializer:Json_deserializers.list_streams_output_of_yojson ~error_deserializer

  let request context (request : list_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_streams_input) =
    Smaws_Lib.Direct.call context operation request
end
