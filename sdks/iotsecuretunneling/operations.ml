open Types
open Service_metadata

module CloseTunnel = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : close_tunnel_request) -> [])
      ~input_serializer:(fun (request : close_tunnel_request) ->
        Json_serializers.close_tunnel_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.CloseTunnel" ~service
      ~output_deserializer:Json_deserializers.close_tunnel_response_of_yojson ~error_deserializer

  let request context (request : close_tunnel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : close_tunnel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTunnel = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_tunnel_request) -> [])
      ~input_serializer:(fun (request : describe_tunnel_request) ->
        Json_serializers.describe_tunnel_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.DescribeTunnel" ~service
      ~output_deserializer:Json_deserializers.describe_tunnel_response_of_yojson ~error_deserializer

  let request context (request : describe_tunnel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tunnel_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTunnels = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tunnels_request) -> [])
      ~input_serializer:(fun (request : list_tunnels_request) ->
        Json_serializers.list_tunnels_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.ListTunnels" ~service
      ~output_deserializer:Json_deserializers.list_tunnels_response_of_yojson ~error_deserializer

  let request context (request : list_tunnels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tunnels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tunnels_request) (output : list_tunnels_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tunnels_request) = Smaws_Lib.Direct.pages context paginator input
end

module OpenTunnel = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iotsecuretunneling#LimitExceededException"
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
      ~endpoint_params:(fun (_ : open_tunnel_request) -> [])
      ~input_serializer:(fun (request : open_tunnel_request) ->
        Json_serializers.open_tunnel_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.OpenTunnel" ~service
      ~output_deserializer:Json_deserializers.open_tunnel_response_of_yojson ~error_deserializer

  let request context (request : open_tunnel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : open_tunnel_request) =
    Smaws_Lib.Direct.call context operation request
end

module RotateTunnelAccessToken = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : rotate_tunnel_access_token_request) -> [])
      ~input_serializer:(fun (request : rotate_tunnel_access_token_request) ->
        Json_serializers.rotate_tunnel_access_token_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.RotateTunnelAccessToken" ~service
      ~output_deserializer:Json_deserializers.rotate_tunnel_access_token_response_of_yojson
      ~error_deserializer

  let request context (request : rotate_tunnel_access_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rotate_tunnel_access_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.iotsecuretunneling#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"IoTSecuredTunneling.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
