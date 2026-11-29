open Types
open Service_metadata

module BatchExecuteStatement = struct
  let error_to_string = function
    | `ActiveSessionsExceededException _ ->
        "com.amazonaws.redshiftdata#ActiveSessionsExceededException"
    | `ActiveStatementsExceededException _ ->
        "com.amazonaws.redshiftdata#ActiveStatementsExceededException"
    | `BatchExecuteStatementException _ ->
        "com.amazonaws.redshiftdata#BatchExecuteStatementException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActiveSessionsExceededException" ->
          `ActiveSessionsExceededException
            (Json_deserializers.active_sessions_exceeded_exception_of_yojson tree path)
      | _, "ActiveStatementsExceededException" ->
          `ActiveStatementsExceededException
            (Json_deserializers.active_statements_exceeded_exception_of_yojson tree path)
      | _, "BatchExecuteStatementException" ->
          `BatchExecuteStatementException
            (Json_deserializers.batch_execute_statement_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_execute_statement_input) -> [])
      ~input_serializer:(fun (request : batch_execute_statement_input) ->
        Json_serializers.batch_execute_statement_input_to_yojson request)
      ~shape_name:"RedshiftData.BatchExecuteStatement" ~service
      ~output_deserializer:Json_deserializers.batch_execute_statement_output_of_yojson
      ~error_deserializer

  let request context (request : batch_execute_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_execute_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelStatement = struct
  let error_to_string = function
    | `DatabaseConnectionException _ -> "com.amazonaws.redshiftdata#DatabaseConnectionException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `QueryTimeoutException _ -> "com.amazonaws.redshiftdata#QueryTimeoutException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DatabaseConnectionException" ->
          `DatabaseConnectionException
            (Json_deserializers.database_connection_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "QueryTimeoutException" ->
          `QueryTimeoutException (Json_deserializers.query_timeout_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_statement_request) -> [])
      ~input_serializer:(fun (request : cancel_statement_request) ->
        Json_serializers.cancel_statement_request_to_yojson request)
      ~shape_name:"RedshiftData.CancelStatement" ~service
      ~output_deserializer:Json_deserializers.cancel_statement_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_statement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_statement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_statement_request) -> [])
      ~input_serializer:(fun (request : describe_statement_request) ->
        Json_serializers.describe_statement_request_to_yojson request)
      ~shape_name:"RedshiftData.DescribeStatement" ~service
      ~output_deserializer:Json_deserializers.describe_statement_response_of_yojson
      ~error_deserializer

  let request context (request : describe_statement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_statement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTable = struct
  let error_to_string = function
    | `DatabaseConnectionException _ -> "com.amazonaws.redshiftdata#DatabaseConnectionException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `QueryTimeoutException _ -> "com.amazonaws.redshiftdata#QueryTimeoutException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DatabaseConnectionException" ->
          `DatabaseConnectionException
            (Json_deserializers.database_connection_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "QueryTimeoutException" ->
          `QueryTimeoutException (Json_deserializers.query_timeout_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~shape_name:"RedshiftData.DescribeTable" ~service
      ~output_deserializer:Json_deserializers.describe_table_response_of_yojson ~error_deserializer

  let request context (request : describe_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_table_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_table_request) (output : describe_table_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_table_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_table_response) =
    match output.column_list with Some items -> items | None -> []
end

module ExecuteStatement = struct
  let error_to_string = function
    | `ActiveSessionsExceededException _ ->
        "com.amazonaws.redshiftdata#ActiveSessionsExceededException"
    | `ActiveStatementsExceededException _ ->
        "com.amazonaws.redshiftdata#ActiveStatementsExceededException"
    | `ExecuteStatementException _ -> "com.amazonaws.redshiftdata#ExecuteStatementException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ActiveSessionsExceededException" ->
          `ActiveSessionsExceededException
            (Json_deserializers.active_sessions_exceeded_exception_of_yojson tree path)
      | _, "ActiveStatementsExceededException" ->
          `ActiveStatementsExceededException
            (Json_deserializers.active_statements_exceeded_exception_of_yojson tree path)
      | _, "ExecuteStatementException" ->
          `ExecuteStatementException
            (Json_deserializers.execute_statement_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_statement_input) -> [])
      ~input_serializer:(fun (request : execute_statement_input) ->
        Json_serializers.execute_statement_input_to_yojson request)
      ~shape_name:"RedshiftData.ExecuteStatement" ~service
      ~output_deserializer:Json_deserializers.execute_statement_output_of_yojson ~error_deserializer

  let request context (request : execute_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetStatementResult = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_statement_result_request) -> [])
      ~input_serializer:(fun (request : get_statement_result_request) ->
        Json_serializers.get_statement_result_request_to_yojson request)
      ~shape_name:"RedshiftData.GetStatementResult" ~service
      ~output_deserializer:Json_deserializers.get_statement_result_response_of_yojson
      ~error_deserializer

  let request context (request : get_statement_result_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_statement_result_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_statement_result_request) (output : get_statement_result_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_statement_result_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_statement_result_response) =
    match Some output.records with Some items -> items | None -> []
end

module GetStatementResultV2 = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_statement_result_v2_request) -> [])
      ~input_serializer:(fun (request : get_statement_result_v2_request) ->
        Json_serializers.get_statement_result_v2_request_to_yojson request)
      ~shape_name:"RedshiftData.GetStatementResultV2" ~service
      ~output_deserializer:Json_deserializers.get_statement_result_v2_response_of_yojson
      ~error_deserializer

  let request context (request : get_statement_result_v2_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_statement_result_v2_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_statement_result_v2_request)
          (output : get_statement_result_v2_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_statement_result_v2_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_statement_result_v2_response) =
    match Some output.records with Some items -> items | None -> []
end

module ListDatabases = struct
  let error_to_string = function
    | `DatabaseConnectionException _ -> "com.amazonaws.redshiftdata#DatabaseConnectionException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `QueryTimeoutException _ -> "com.amazonaws.redshiftdata#QueryTimeoutException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DatabaseConnectionException" ->
          `DatabaseConnectionException
            (Json_deserializers.database_connection_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "QueryTimeoutException" ->
          `QueryTimeoutException (Json_deserializers.query_timeout_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~shape_name:"RedshiftData.ListDatabases" ~service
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

  let items (output : list_databases_response) =
    match output.databases with Some items -> items | None -> []
end

module ListSchemas = struct
  let error_to_string = function
    | `DatabaseConnectionException _ -> "com.amazonaws.redshiftdata#DatabaseConnectionException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `QueryTimeoutException _ -> "com.amazonaws.redshiftdata#QueryTimeoutException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DatabaseConnectionException" ->
          `DatabaseConnectionException
            (Json_deserializers.database_connection_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "QueryTimeoutException" ->
          `QueryTimeoutException (Json_deserializers.query_timeout_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_schemas_request) -> [])
      ~input_serializer:(fun (request : list_schemas_request) ->
        Json_serializers.list_schemas_request_to_yojson request)
      ~shape_name:"RedshiftData.ListSchemas" ~service
      ~output_deserializer:Json_deserializers.list_schemas_response_of_yojson ~error_deserializer

  let request context (request : list_schemas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_schemas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_schemas_request) (output : list_schemas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_schemas_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_schemas_response) =
    match output.schemas with Some items -> items | None -> []
end

module ListStatements = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_statements_request) -> [])
      ~input_serializer:(fun (request : list_statements_request) ->
        Json_serializers.list_statements_request_to_yojson request)
      ~shape_name:"RedshiftData.ListStatements" ~service
      ~output_deserializer:Json_deserializers.list_statements_response_of_yojson ~error_deserializer

  let request context (request : list_statements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_statements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_statements_request) (output : list_statements_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_statements_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_statements_response) =
    match Some output.statements with Some items -> items | None -> []
end

module ListTables = struct
  let error_to_string = function
    | `DatabaseConnectionException _ -> "com.amazonaws.redshiftdata#DatabaseConnectionException"
    | `InternalServerException _ -> "com.amazonaws.redshiftdata#InternalServerException"
    | `QueryTimeoutException _ -> "com.amazonaws.redshiftdata#QueryTimeoutException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftdata#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftdata#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DatabaseConnectionException" ->
          `DatabaseConnectionException
            (Json_deserializers.database_connection_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "QueryTimeoutException" ->
          `QueryTimeoutException (Json_deserializers.query_timeout_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~shape_name:"RedshiftData.ListTables" ~service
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

  let items (output : list_tables_response) =
    match output.tables with Some items -> items | None -> []
end
