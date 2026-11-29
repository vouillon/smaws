open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `QueryExecutionException of query_execution_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamquery#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamquery#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamquery#InvalidEndpointException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamquery#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamquery#ValidationException"
    | `ConflictException _ -> "com.amazonaws.timestreamquery#ConflictException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamquery#ServiceQuotaExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamquery#ResourceNotFoundException"
    | `QueryExecutionException _ -> "com.amazonaws.timestreamquery#QueryExecutionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "QueryExecutionException" ->
          `QueryExecutionException
            (Json_deserializers.query_execution_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CancelQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_query_request) -> [])
      ~input_serializer:(fun (request : cancel_query_request) ->
        Json_serializers.cancel_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.CancelQuery" ~service
      ~output_deserializer:Json_deserializers.cancel_query_response_of_yojson ~error_deserializer

  let request context (request : cancel_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScheduledQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : create_scheduled_query_request) ->
        Json_serializers.create_scheduled_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.CreateScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.create_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : create_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : delete_scheduled_query_request) ->
        Json_serializers.delete_scheduled_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DeleteScheduledQuery" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_settings_request) -> [])
      ~input_serializer:(fun (request : describe_account_settings_request) ->
        Json_serializers.describe_account_settings_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeAccountSettings" ~service
      ~output_deserializer:Json_deserializers.describe_account_settings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_endpoints_request) ->
        Json_serializers.describe_endpoints_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeEndpoints" ~service
      ~output_deserializer:Json_deserializers.describe_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScheduledQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : describe_scheduled_query_request) ->
        Json_serializers.describe_scheduled_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.describe_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteScheduledQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : execute_scheduled_query_request) ->
        Json_serializers.execute_scheduled_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ExecuteScheduledQuery" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : execute_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListScheduledQueries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_scheduled_queries_request) -> [])
      ~input_serializer:(fun (request : list_scheduled_queries_request) ->
        Json_serializers.list_scheduled_queries_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ListScheduledQueries" ~service
      ~output_deserializer:Json_deserializers.list_scheduled_queries_response_of_yojson
      ~error_deserializer

  let request context (request : list_scheduled_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_scheduled_queries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_scheduled_queries_request) (output : list_scheduled_queries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_scheduled_queries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_scheduled_queries_response) =
    match Some output.scheduled_queries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match Some output.tags with Some items -> items | None -> []
end

module PrepareQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : prepare_query_request) -> [])
      ~input_serializer:(fun (request : prepare_query_request) ->
        Json_serializers.prepare_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.PrepareQuery" ~service
      ~output_deserializer:Json_deserializers.prepare_query_response_of_yojson ~error_deserializer

  let request context (request : prepare_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : prepare_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module Query = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `QueryExecutionException of query_execution_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : query_request) -> [])
      ~input_serializer:(fun (request : query_request) ->
        Json_serializers.query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.Query" ~service
      ~output_deserializer:Json_deserializers.query_response_of_yojson ~error_deserializer

  let request context (request : query_request) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : query_request) (output : query_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : query_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : query_response) =
    match Some output.rows with Some items -> items | None -> []
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"Timestream_20181101.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Timestream_20181101.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_account_settings_request) -> [])
      ~input_serializer:(fun (request : update_account_settings_request) ->
        Json_serializers.update_account_settings_request_to_yojson request)
      ~shape_name:"Timestream_20181101.UpdateAccountSettings" ~service
      ~output_deserializer:Json_deserializers.update_account_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScheduledQuery = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : update_scheduled_query_request) ->
        Json_serializers.update_scheduled_query_request_to_yojson request)
      ~shape_name:"Timestream_20181101.UpdateScheduledQuery" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end
