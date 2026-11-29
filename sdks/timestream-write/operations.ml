open Types
open Service_metadata

module CreateBatchLoadTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreamwrite#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_batch_load_task_request) -> [])
      ~input_serializer:(fun (request : create_batch_load_task_request) ->
        Json_serializers.create_batch_load_task_request_to_yojson request)
      ~shape_name:"Timestream_20181101.CreateBatchLoadTask" ~service
      ~output_deserializer:Json_deserializers.create_batch_load_task_response_of_yojson
      ~error_deserializer

  let request context (request : create_batch_load_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_load_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreamwrite#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_database_request) -> [])
      ~input_serializer:(fun (request : create_database_request) ->
        Json_serializers.create_database_request_to_yojson request)
      ~shape_name:"Timestream_20181101.CreateDatabase" ~service
      ~output_deserializer:Json_deserializers.create_database_response_of_yojson ~error_deserializer

  let request context (request : create_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreamwrite#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_table_request) -> [])
      ~input_serializer:(fun (request : create_table_request) ->
        Json_serializers.create_table_request_to_yojson request)
      ~shape_name:"Timestream_20181101.CreateTable" ~service
      ~output_deserializer:Json_deserializers.create_table_response_of_yojson ~error_deserializer

  let request context (request : create_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_database_request) -> [])
      ~input_serializer:(fun (request : delete_database_request) ->
        Json_serializers.delete_database_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DeleteDatabase" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_table_request) -> [])
      ~input_serializer:(fun (request : delete_table_request) ->
        Json_serializers.delete_table_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DeleteTable" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBatchLoadTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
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
      ~endpoint_params:(fun (_ : describe_batch_load_task_request) -> [])
      ~input_serializer:(fun (request : describe_batch_load_task_request) ->
        Json_serializers.describe_batch_load_task_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeBatchLoadTask" ~service
      ~output_deserializer:Json_deserializers.describe_batch_load_task_response_of_yojson
      ~error_deserializer

  let request context (request : describe_batch_load_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_batch_load_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_database_request) -> [])
      ~input_serializer:(fun (request : describe_database_request) ->
        Json_serializers.describe_database_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeDatabase" ~service
      ~output_deserializer:Json_deserializers.describe_database_response_of_yojson
      ~error_deserializer

  let request context (request : describe_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoints = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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

module DescribeTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_table_request) -> [])
      ~input_serializer:(fun (request : describe_table_request) ->
        Json_serializers.describe_table_request_to_yojson request)
      ~shape_name:"Timestream_20181101.DescribeTable" ~service
      ~output_deserializer:Json_deserializers.describe_table_response_of_yojson ~error_deserializer

  let request context (request : describe_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListBatchLoadTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_batch_load_tasks_request) -> [])
      ~input_serializer:(fun (request : list_batch_load_tasks_request) ->
        Json_serializers.list_batch_load_tasks_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ListBatchLoadTasks" ~service
      ~output_deserializer:Json_deserializers.list_batch_load_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : list_batch_load_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_batch_load_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_batch_load_tasks_request) (output : list_batch_load_tasks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_batch_load_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDatabases = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_databases_request) -> [])
      ~input_serializer:(fun (request : list_databases_request) ->
        Json_serializers.list_databases_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ListDatabases" ~service
      ~output_deserializer:Json_deserializers.list_databases_response_of_yojson ~error_deserializer

  let request context (request : list_databases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_databases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_databases_request) (output : list_databases_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_databases_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTables = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tables_request) -> [])
      ~input_serializer:(fun (request : list_tables_request) ->
        Json_serializers.list_tables_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ListTables" ~service
      ~output_deserializer:Json_deserializers.list_tables_response_of_yojson ~error_deserializer

  let request context (request : list_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tables_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tables_request) (output : list_tables_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tables_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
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
end

module ResumeBatchLoadTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : resume_batch_load_task_request) -> [])
      ~input_serializer:(fun (request : resume_batch_load_task_request) ->
        Json_serializers.resume_batch_load_task_request_to_yojson request)
      ~shape_name:"Timestream_20181101.ResumeBatchLoadTask" ~service
      ~output_deserializer:Json_deserializers.resume_batch_load_task_response_of_yojson
      ~error_deserializer

  let request context (request : resume_batch_load_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_batch_load_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
  let error_to_string = function
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidEndpointException" ->
          `InvalidEndpointException
            (Json_deserializers.invalid_endpoint_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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

module UpdateDatabase = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreamwrite#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_database_request) -> [])
      ~input_serializer:(fun (request : update_database_request) ->
        Json_serializers.update_database_request_to_yojson request)
      ~shape_name:"Timestream_20181101.UpdateDatabase" ~service
      ~output_deserializer:Json_deserializers.update_database_response_of_yojson ~error_deserializer

  let request context (request : update_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      ~endpoint_params:(fun (_ : update_table_request) -> [])
      ~input_serializer:(fun (request : update_table_request) ->
        Json_serializers.update_table_request_to_yojson request)
      ~shape_name:"Timestream_20181101.UpdateTable" ~service
      ~output_deserializer:Json_deserializers.update_table_response_of_yojson ~error_deserializer

  let request context (request : update_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module WriteRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreamwrite#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreamwrite#InternalServerException"
    | `InvalidEndpointException _ -> "com.amazonaws.timestreamwrite#InvalidEndpointException"
    | `RejectedRecordsException _ -> "com.amazonaws.timestreamwrite#RejectedRecordsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreamwrite#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreamwrite#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreamwrite#ValidationException"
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
      | _, "RejectedRecordsException" ->
          `RejectedRecordsException
            (Json_deserializers.rejected_records_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : write_records_request) -> [])
      ~input_serializer:(fun (request : write_records_request) ->
        Json_serializers.write_records_request_to_yojson request)
      ~shape_name:"Timestream_20181101.WriteRecords" ~service
      ~output_deserializer:Json_deserializers.write_records_response_of_yojson ~error_deserializer

  let request context (request : write_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : write_records_request) =
    Smaws_Lib.Direct.call context operation request
end
