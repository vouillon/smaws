open Types
open Service_metadata

module GetRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspacesstreams#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspacesstreams#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspacesstreams#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.keyspacesstreams#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.keyspacesstreams#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_records_input) -> [])
      ~input_serializer:(fun (request : get_records_input) ->
        Json_serializers.get_records_input_to_yojson request)
      ~shape_name:"KeyspacesStreams.GetRecords" ~service
      ~output_deserializer:Json_deserializers.get_records_output_of_yojson ~error_deserializer

  let request context (request : get_records_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_records_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetShardIterator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspacesstreams#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspacesstreams#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspacesstreams#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.keyspacesstreams#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.keyspacesstreams#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_shard_iterator_input) -> [])
      ~input_serializer:(fun (request : get_shard_iterator_input) ->
        Json_serializers.get_shard_iterator_input_to_yojson request)
      ~shape_name:"KeyspacesStreams.GetShardIterator" ~service
      ~output_deserializer:Json_deserializers.get_shard_iterator_output_of_yojson
      ~error_deserializer

  let request context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspacesstreams#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspacesstreams#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspacesstreams#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.keyspacesstreams#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.keyspacesstreams#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_stream_input) -> [])
      ~input_serializer:(fun (request : get_stream_input) ->
        Json_serializers.get_stream_input_to_yojson request)
      ~shape_name:"KeyspacesStreams.GetStream" ~service
      ~output_deserializer:Json_deserializers.get_stream_output_of_yojson ~error_deserializer

  let request context (request : get_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_stream_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_stream_input) (output : get_stream_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_stream_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_stream_output) =
    match output.shards with Some items -> items | None -> []
end

module ListStreams = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspacesstreams#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspacesstreams#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspacesstreams#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.keyspacesstreams#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.keyspacesstreams#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_streams_input) -> [])
      ~input_serializer:(fun (request : list_streams_input) ->
        Json_serializers.list_streams_input_to_yojson request)
      ~shape_name:"KeyspacesStreams.ListStreams" ~service
      ~output_deserializer:Json_deserializers.list_streams_output_of_yojson ~error_deserializer

  let request context (request : list_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_streams_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_streams_input) (output : list_streams_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_streams_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_streams_output) =
    match output.streams with Some items -> items | None -> []
end
