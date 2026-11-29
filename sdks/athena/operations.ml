open Types
open Service_metadata

module BatchGetNamedQuery = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_named_query_input) -> [])
      ~input_serializer:(fun (request : batch_get_named_query_input) ->
        Json_serializers.batch_get_named_query_input_to_yojson request)
      ~shape_name:"AmazonAthena.BatchGetNamedQuery" ~service
      ~output_deserializer:Json_deserializers.batch_get_named_query_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_named_query_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_named_query_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetPreparedStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_prepared_statement_input) -> [])
      ~input_serializer:(fun (request : batch_get_prepared_statement_input) ->
        Json_serializers.batch_get_prepared_statement_input_to_yojson request)
      ~shape_name:"AmazonAthena.BatchGetPreparedStatement" ~service
      ~output_deserializer:Json_deserializers.batch_get_prepared_statement_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_prepared_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_prepared_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetQueryExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_query_execution_input) -> [])
      ~input_serializer:(fun (request : batch_get_query_execution_input) ->
        Json_serializers.batch_get_query_execution_input_to_yojson request)
      ~shape_name:"AmazonAthena.BatchGetQueryExecution" ~service
      ~output_deserializer:Json_deserializers.batch_get_query_execution_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_query_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_query_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelCapacityReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : cancel_capacity_reservation_input) ->
        Json_serializers.cancel_capacity_reservation_input_to_yojson request)
      ~shape_name:"AmazonAthena.CancelCapacityReservation" ~service
      ~output_deserializer:Json_deserializers.cancel_capacity_reservation_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : create_capacity_reservation_input) ->
        Json_serializers.create_capacity_reservation_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreateCapacityReservation" ~service
      ~output_deserializer:Json_deserializers.create_capacity_reservation_output_of_yojson
      ~error_deserializer

  let request context (request : create_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataCatalog = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_catalog_input) -> [])
      ~input_serializer:(fun (request : create_data_catalog_input) ->
        Json_serializers.create_data_catalog_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreateDataCatalog" ~service
      ~output_deserializer:Json_deserializers.create_data_catalog_output_of_yojson
      ~error_deserializer

  let request context (request : create_data_catalog_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_catalog_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNamedQuery = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_named_query_input) -> [])
      ~input_serializer:(fun (request : create_named_query_input) ->
        Json_serializers.create_named_query_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreateNamedQuery" ~service
      ~output_deserializer:Json_deserializers.create_named_query_output_of_yojson
      ~error_deserializer

  let request context (request : create_named_query_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_named_query_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNotebook = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_notebook_input) -> [])
      ~input_serializer:(fun (request : create_notebook_input) ->
        Json_serializers.create_notebook_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreateNotebook" ~service
      ~output_deserializer:Json_deserializers.create_notebook_output_of_yojson ~error_deserializer

  let request context (request : create_notebook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_notebook_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePreparedStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_prepared_statement_input) -> [])
      ~input_serializer:(fun (request : create_prepared_statement_input) ->
        Json_serializers.create_prepared_statement_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreatePreparedStatement" ~service
      ~output_deserializer:Json_deserializers.create_prepared_statement_output_of_yojson
      ~error_deserializer

  let request context (request : create_prepared_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_prepared_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePresignedNotebookUrl = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_presigned_notebook_url_request) -> [])
      ~input_serializer:(fun (request : create_presigned_notebook_url_request) ->
        Json_serializers.create_presigned_notebook_url_request_to_yojson request)
      ~shape_name:"AmazonAthena.CreatePresignedNotebookUrl" ~service
      ~output_deserializer:Json_deserializers.create_presigned_notebook_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_presigned_notebook_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_presigned_notebook_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkGroup = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_work_group_input) -> [])
      ~input_serializer:(fun (request : create_work_group_input) ->
        Json_serializers.create_work_group_input_to_yojson request)
      ~shape_name:"AmazonAthena.CreateWorkGroup" ~service
      ~output_deserializer:Json_deserializers.create_work_group_output_of_yojson ~error_deserializer

  let request context (request : create_work_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_work_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCapacityReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : delete_capacity_reservation_input) ->
        Json_serializers.delete_capacity_reservation_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeleteCapacityReservation" ~service
      ~output_deserializer:Json_deserializers.delete_capacity_reservation_output_of_yojson
      ~error_deserializer

  let request context (request : delete_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataCatalog = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_catalog_input) -> [])
      ~input_serializer:(fun (request : delete_data_catalog_input) ->
        Json_serializers.delete_data_catalog_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeleteDataCatalog" ~service
      ~output_deserializer:Json_deserializers.delete_data_catalog_output_of_yojson
      ~error_deserializer

  let request context (request : delete_data_catalog_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_catalog_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNamedQuery = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_named_query_input) -> [])
      ~input_serializer:(fun (request : delete_named_query_input) ->
        Json_serializers.delete_named_query_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeleteNamedQuery" ~service
      ~output_deserializer:Json_deserializers.delete_named_query_output_of_yojson
      ~error_deserializer

  let request context (request : delete_named_query_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_named_query_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotebook = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_notebook_input) -> [])
      ~input_serializer:(fun (request : delete_notebook_input) ->
        Json_serializers.delete_notebook_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeleteNotebook" ~service
      ~output_deserializer:Json_deserializers.delete_notebook_output_of_yojson ~error_deserializer

  let request context (request : delete_notebook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notebook_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePreparedStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_prepared_statement_input) -> [])
      ~input_serializer:(fun (request : delete_prepared_statement_input) ->
        Json_serializers.delete_prepared_statement_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeletePreparedStatement" ~service
      ~output_deserializer:Json_deserializers.delete_prepared_statement_output_of_yojson
      ~error_deserializer

  let request context (request : delete_prepared_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_prepared_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkGroup = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_work_group_input) -> [])
      ~input_serializer:(fun (request : delete_work_group_input) ->
        Json_serializers.delete_work_group_input_to_yojson request)
      ~shape_name:"AmazonAthena.DeleteWorkGroup" ~service
      ~output_deserializer:Json_deserializers.delete_work_group_output_of_yojson ~error_deserializer

  let request context (request : delete_work_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_work_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExportNotebook = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_notebook_input) -> [])
      ~input_serializer:(fun (request : export_notebook_input) ->
        Json_serializers.export_notebook_input_to_yojson request)
      ~shape_name:"AmazonAthena.ExportNotebook" ~service
      ~output_deserializer:Json_deserializers.export_notebook_output_of_yojson ~error_deserializer

  let request context (request : export_notebook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_notebook_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCalculationExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_calculation_execution_request) -> [])
      ~input_serializer:(fun (request : get_calculation_execution_request) ->
        Json_serializers.get_calculation_execution_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetCalculationExecution" ~service
      ~output_deserializer:Json_deserializers.get_calculation_execution_response_of_yojson
      ~error_deserializer

  let request context (request : get_calculation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_calculation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCalculationExecutionCode = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_calculation_execution_code_request) -> [])
      ~input_serializer:(fun (request : get_calculation_execution_code_request) ->
        Json_serializers.get_calculation_execution_code_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetCalculationExecutionCode" ~service
      ~output_deserializer:Json_deserializers.get_calculation_execution_code_response_of_yojson
      ~error_deserializer

  let request context (request : get_calculation_execution_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_calculation_execution_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCalculationExecutionStatus = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_calculation_execution_status_request) -> [])
      ~input_serializer:(fun (request : get_calculation_execution_status_request) ->
        Json_serializers.get_calculation_execution_status_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetCalculationExecutionStatus" ~service
      ~output_deserializer:Json_deserializers.get_calculation_execution_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_calculation_execution_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_calculation_execution_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityAssignmentConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_capacity_assignment_configuration_input) -> [])
      ~input_serializer:(fun (request : get_capacity_assignment_configuration_input) ->
        Json_serializers.get_capacity_assignment_configuration_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetCapacityAssignmentConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_capacity_assignment_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : get_capacity_assignment_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_assignment_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : get_capacity_reservation_input) ->
        Json_serializers.get_capacity_reservation_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetCapacityReservation" ~service
      ~output_deserializer:Json_deserializers.get_capacity_reservation_output_of_yojson
      ~error_deserializer

  let request context (request : get_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataCatalog = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_catalog_input) -> [])
      ~input_serializer:(fun (request : get_data_catalog_input) ->
        Json_serializers.get_data_catalog_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetDataCatalog" ~service
      ~output_deserializer:Json_deserializers.get_data_catalog_output_of_yojson ~error_deserializer

  let request context (request : get_data_catalog_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_catalog_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDatabase = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `MetadataException _ -> "com.amazonaws.athena#MetadataException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "MetadataException" ->
          `MetadataException (Json_deserializers.metadata_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_database_input) -> [])
      ~input_serializer:(fun (request : get_database_input) ->
        Json_serializers.get_database_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetDatabase" ~service
      ~output_deserializer:Json_deserializers.get_database_output_of_yojson ~error_deserializer

  let request context (request : get_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetNamedQuery = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_named_query_input) -> [])
      ~input_serializer:(fun (request : get_named_query_input) ->
        Json_serializers.get_named_query_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetNamedQuery" ~service
      ~output_deserializer:Json_deserializers.get_named_query_output_of_yojson ~error_deserializer

  let request context (request : get_named_query_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_named_query_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetNotebookMetadata = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_notebook_metadata_input) -> [])
      ~input_serializer:(fun (request : get_notebook_metadata_input) ->
        Json_serializers.get_notebook_metadata_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetNotebookMetadata" ~service
      ~output_deserializer:Json_deserializers.get_notebook_metadata_output_of_yojson
      ~error_deserializer

  let request context (request : get_notebook_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_notebook_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPreparedStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_prepared_statement_input) -> [])
      ~input_serializer:(fun (request : get_prepared_statement_input) ->
        Json_serializers.get_prepared_statement_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetPreparedStatement" ~service
      ~output_deserializer:Json_deserializers.get_prepared_statement_output_of_yojson
      ~error_deserializer

  let request context (request : get_prepared_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_prepared_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueryExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_query_execution_input) -> [])
      ~input_serializer:(fun (request : get_query_execution_input) ->
        Json_serializers.get_query_execution_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetQueryExecution" ~service
      ~output_deserializer:Json_deserializers.get_query_execution_output_of_yojson
      ~error_deserializer

  let request context (request : get_query_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueryResults = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_query_results_input) -> [])
      ~input_serializer:(fun (request : get_query_results_input) ->
        Json_serializers.get_query_results_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetQueryResults" ~service
      ~output_deserializer:Json_deserializers.get_query_results_output_of_yojson ~error_deserializer

  let request context (request : get_query_results_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_results_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_query_results_input) (output : get_query_results_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_query_results_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetQueryRuntimeStatistics = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_query_runtime_statistics_input) -> [])
      ~input_serializer:(fun (request : get_query_runtime_statistics_input) ->
        Json_serializers.get_query_runtime_statistics_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetQueryRuntimeStatistics" ~service
      ~output_deserializer:Json_deserializers.get_query_runtime_statistics_output_of_yojson
      ~error_deserializer

  let request context (request : get_query_runtime_statistics_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_runtime_statistics_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceDashboard = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_dashboard_request) -> [])
      ~input_serializer:(fun (request : get_resource_dashboard_request) ->
        Json_serializers.get_resource_dashboard_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetResourceDashboard" ~service
      ~output_deserializer:Json_deserializers.get_resource_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_session_request) -> [])
      ~input_serializer:(fun (request : get_session_request) ->
        Json_serializers.get_session_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetSession" ~service
      ~output_deserializer:Json_deserializers.get_session_response_of_yojson ~error_deserializer

  let request context (request : get_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSessionEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_session_endpoint_request) -> [])
      ~input_serializer:(fun (request : get_session_endpoint_request) ->
        Json_serializers.get_session_endpoint_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetSessionEndpoint" ~service
      ~output_deserializer:Json_deserializers.get_session_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : get_session_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSessionStatus = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_session_status_request) -> [])
      ~input_serializer:(fun (request : get_session_status_request) ->
        Json_serializers.get_session_status_request_to_yojson request)
      ~shape_name:"AmazonAthena.GetSessionStatus" ~service
      ~output_deserializer:Json_deserializers.get_session_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_session_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableMetadata = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `MetadataException _ -> "com.amazonaws.athena#MetadataException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "MetadataException" ->
          `MetadataException (Json_deserializers.metadata_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_metadata_input) -> [])
      ~input_serializer:(fun (request : get_table_metadata_input) ->
        Json_serializers.get_table_metadata_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetTableMetadata" ~service
      ~output_deserializer:Json_deserializers.get_table_metadata_output_of_yojson
      ~error_deserializer

  let request context (request : get_table_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkGroup = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_work_group_input) -> [])
      ~input_serializer:(fun (request : get_work_group_input) ->
        Json_serializers.get_work_group_input_to_yojson request)
      ~shape_name:"AmazonAthena.GetWorkGroup" ~service
      ~output_deserializer:Json_deserializers.get_work_group_output_of_yojson ~error_deserializer

  let request context (request : get_work_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_work_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportNotebook = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_notebook_input) -> [])
      ~input_serializer:(fun (request : import_notebook_input) ->
        Json_serializers.import_notebook_input_to_yojson request)
      ~shape_name:"AmazonAthena.ImportNotebook" ~service
      ~output_deserializer:Json_deserializers.import_notebook_output_of_yojson ~error_deserializer

  let request context (request : import_notebook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_notebook_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationDPUSizes = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_dpu_sizes_input) -> [])
      ~input_serializer:(fun (request : list_application_dpu_sizes_input) ->
        Json_serializers.list_application_dpu_sizes_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListApplicationDPUSizes" ~service
      ~output_deserializer:Json_deserializers.list_application_dpu_sizes_output_of_yojson
      ~error_deserializer

  let request context (request : list_application_dpu_sizes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_dpu_sizes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_dpu_sizes_input)
          (output : list_application_dpu_sizes_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_dpu_sizes_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListCalculationExecutions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_calculation_executions_request) -> [])
      ~input_serializer:(fun (request : list_calculation_executions_request) ->
        Json_serializers.list_calculation_executions_request_to_yojson request)
      ~shape_name:"AmazonAthena.ListCalculationExecutions" ~service
      ~output_deserializer:Json_deserializers.list_calculation_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_calculation_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_calculation_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_calculation_executions_request)
          (output : list_calculation_executions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_calculation_executions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListCapacityReservations = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_capacity_reservations_input) -> [])
      ~input_serializer:(fun (request : list_capacity_reservations_input) ->
        Json_serializers.list_capacity_reservations_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListCapacityReservations" ~service
      ~output_deserializer:Json_deserializers.list_capacity_reservations_output_of_yojson
      ~error_deserializer

  let request context (request : list_capacity_reservations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_capacity_reservations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_capacity_reservations_input)
          (output : list_capacity_reservations_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_capacity_reservations_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataCatalogs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_catalogs_input) -> [])
      ~input_serializer:(fun (request : list_data_catalogs_input) ->
        Json_serializers.list_data_catalogs_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListDataCatalogs" ~service
      ~output_deserializer:Json_deserializers.list_data_catalogs_output_of_yojson
      ~error_deserializer

  let request context (request : list_data_catalogs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_catalogs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_catalogs_input) (output : list_data_catalogs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_catalogs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_data_catalogs_output) =
    match output.data_catalogs_summary with Some items -> items | None -> []
end

module ListDatabases = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `MetadataException _ -> "com.amazonaws.athena#MetadataException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "MetadataException" ->
          `MetadataException (Json_deserializers.metadata_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_databases_input) -> [])
      ~input_serializer:(fun (request : list_databases_input) ->
        Json_serializers.list_databases_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListDatabases" ~service
      ~output_deserializer:Json_deserializers.list_databases_output_of_yojson ~error_deserializer

  let request context (request : list_databases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_databases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_databases_input) (output : list_databases_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_databases_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_databases_output) =
    match output.database_list with Some items -> items | None -> []
end

module ListEngineVersions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_engine_versions_input) -> [])
      ~input_serializer:(fun (request : list_engine_versions_input) ->
        Json_serializers.list_engine_versions_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListEngineVersions" ~service
      ~output_deserializer:Json_deserializers.list_engine_versions_output_of_yojson
      ~error_deserializer

  let request context (request : list_engine_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engine_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engine_versions_input) (output : list_engine_versions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engine_versions_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListExecutors = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_executors_request) -> [])
      ~input_serializer:(fun (request : list_executors_request) ->
        Json_serializers.list_executors_request_to_yojson request)
      ~shape_name:"AmazonAthena.ListExecutors" ~service
      ~output_deserializer:Json_deserializers.list_executors_response_of_yojson ~error_deserializer

  let request context (request : list_executors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_executors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_executors_request) (output : list_executors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_executors_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListNamedQueries = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_named_queries_input) -> [])
      ~input_serializer:(fun (request : list_named_queries_input) ->
        Json_serializers.list_named_queries_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListNamedQueries" ~service
      ~output_deserializer:Json_deserializers.list_named_queries_output_of_yojson
      ~error_deserializer

  let request context (request : list_named_queries_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_named_queries_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_named_queries_input) (output : list_named_queries_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_named_queries_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListNotebookMetadata = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_notebook_metadata_input) -> [])
      ~input_serializer:(fun (request : list_notebook_metadata_input) ->
        Json_serializers.list_notebook_metadata_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListNotebookMetadata" ~service
      ~output_deserializer:Json_deserializers.list_notebook_metadata_output_of_yojson
      ~error_deserializer

  let request context (request : list_notebook_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notebook_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListNotebookSessions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_notebook_sessions_request) -> [])
      ~input_serializer:(fun (request : list_notebook_sessions_request) ->
        Json_serializers.list_notebook_sessions_request_to_yojson request)
      ~shape_name:"AmazonAthena.ListNotebookSessions" ~service
      ~output_deserializer:Json_deserializers.list_notebook_sessions_response_of_yojson
      ~error_deserializer

  let request context (request : list_notebook_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notebook_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPreparedStatements = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_prepared_statements_input) -> [])
      ~input_serializer:(fun (request : list_prepared_statements_input) ->
        Json_serializers.list_prepared_statements_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListPreparedStatements" ~service
      ~output_deserializer:Json_deserializers.list_prepared_statements_output_of_yojson
      ~error_deserializer

  let request context (request : list_prepared_statements_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_prepared_statements_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_prepared_statements_input) (output : list_prepared_statements_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_prepared_statements_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListQueryExecutions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_query_executions_input) -> [])
      ~input_serializer:(fun (request : list_query_executions_input) ->
        Json_serializers.list_query_executions_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListQueryExecutions" ~service
      ~output_deserializer:Json_deserializers.list_query_executions_output_of_yojson
      ~error_deserializer

  let request context (request : list_query_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_query_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_query_executions_input) (output : list_query_executions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_query_executions_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListSessions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sessions_request) -> [])
      ~input_serializer:(fun (request : list_sessions_request) ->
        Json_serializers.list_sessions_request_to_yojson request)
      ~shape_name:"AmazonAthena.ListSessions" ~service
      ~output_deserializer:Json_deserializers.list_sessions_response_of_yojson ~error_deserializer

  let request context (request : list_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sessions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sessions_request) (output : list_sessions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sessions_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTableMetadata = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `MetadataException _ -> "com.amazonaws.athena#MetadataException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "MetadataException" ->
          `MetadataException (Json_deserializers.metadata_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_table_metadata_input) -> [])
      ~input_serializer:(fun (request : list_table_metadata_input) ->
        Json_serializers.list_table_metadata_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListTableMetadata" ~service
      ~output_deserializer:Json_deserializers.list_table_metadata_output_of_yojson
      ~error_deserializer

  let request context (request : list_table_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_table_metadata_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_table_metadata_input) (output : list_table_metadata_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_table_metadata_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_table_metadata_output) =
    match output.table_metadata_list with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_input) (output : list_tags_for_resource_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_output) =
    match output.tags with Some items -> items | None -> []
end

module ListWorkGroups = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_work_groups_input) -> [])
      ~input_serializer:(fun (request : list_work_groups_input) ->
        Json_serializers.list_work_groups_input_to_yojson request)
      ~shape_name:"AmazonAthena.ListWorkGroups" ~service
      ~output_deserializer:Json_deserializers.list_work_groups_output_of_yojson ~error_deserializer

  let request context (request : list_work_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_work_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_work_groups_input) (output : list_work_groups_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_work_groups_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module PutCapacityAssignmentConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_capacity_assignment_configuration_input) -> [])
      ~input_serializer:(fun (request : put_capacity_assignment_configuration_input) ->
        Json_serializers.put_capacity_assignment_configuration_input_to_yojson request)
      ~shape_name:"AmazonAthena.PutCapacityAssignmentConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_capacity_assignment_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : put_capacity_assignment_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_capacity_assignment_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartCalculationExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_calculation_execution_request) -> [])
      ~input_serializer:(fun (request : start_calculation_execution_request) ->
        Json_serializers.start_calculation_execution_request_to_yojson request)
      ~shape_name:"AmazonAthena.StartCalculationExecution" ~service
      ~output_deserializer:Json_deserializers.start_calculation_execution_response_of_yojson
      ~error_deserializer

  let request context (request : start_calculation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_calculation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartQueryExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_query_execution_input) -> [])
      ~input_serializer:(fun (request : start_query_execution_input) ->
        Json_serializers.start_query_execution_input_to_yojson request)
      ~shape_name:"AmazonAthena.StartQueryExecution" ~service
      ~output_deserializer:Json_deserializers.start_query_execution_output_of_yojson
      ~error_deserializer

  let request context (request : start_query_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_query_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | `SessionAlreadyExistsException _ -> "com.amazonaws.athena#SessionAlreadyExistsException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "SessionAlreadyExistsException" ->
          `SessionAlreadyExistsException
            (Json_deserializers.session_already_exists_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_session_request) -> [])
      ~input_serializer:(fun (request : start_session_request) ->
        Json_serializers.start_session_request_to_yojson request)
      ~shape_name:"AmazonAthena.StartSession" ~service
      ~output_deserializer:Json_deserializers.start_session_response_of_yojson ~error_deserializer

  let request context (request : start_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopCalculationExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_calculation_execution_request) -> [])
      ~input_serializer:(fun (request : stop_calculation_execution_request) ->
        Json_serializers.stop_calculation_execution_request_to_yojson request)
      ~shape_name:"AmazonAthena.StopCalculationExecution" ~service
      ~output_deserializer:Json_deserializers.stop_calculation_execution_response_of_yojson
      ~error_deserializer

  let request context (request : stop_calculation_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_calculation_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopQueryExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_query_execution_input) -> [])
      ~input_serializer:(fun (request : stop_query_execution_input) ->
        Json_serializers.stop_query_execution_input_to_yojson request)
      ~shape_name:"AmazonAthena.StopQueryExecution" ~service
      ~output_deserializer:Json_deserializers.stop_query_execution_output_of_yojson
      ~error_deserializer

  let request context (request : stop_query_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_query_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"AmazonAthena.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_session_request) -> [])
      ~input_serializer:(fun (request : terminate_session_request) ->
        Json_serializers.terminate_session_request_to_yojson request)
      ~shape_name:"AmazonAthena.TerminateSession" ~service
      ~output_deserializer:Json_deserializers.terminate_session_response_of_yojson
      ~error_deserializer

  let request context (request : terminate_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"AmazonAthena.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCapacityReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : update_capacity_reservation_input) ->
        Json_serializers.update_capacity_reservation_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateCapacityReservation" ~service
      ~output_deserializer:Json_deserializers.update_capacity_reservation_output_of_yojson
      ~error_deserializer

  let request context (request : update_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDataCatalog = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_data_catalog_input) -> [])
      ~input_serializer:(fun (request : update_data_catalog_input) ->
        Json_serializers.update_data_catalog_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateDataCatalog" ~service
      ~output_deserializer:Json_deserializers.update_data_catalog_output_of_yojson
      ~error_deserializer

  let request context (request : update_data_catalog_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_data_catalog_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNamedQuery = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_named_query_input) -> [])
      ~input_serializer:(fun (request : update_named_query_input) ->
        Json_serializers.update_named_query_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateNamedQuery" ~service
      ~output_deserializer:Json_deserializers.update_named_query_output_of_yojson
      ~error_deserializer

  let request context (request : update_named_query_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_named_query_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotebook = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notebook_input) -> [])
      ~input_serializer:(fun (request : update_notebook_input) ->
        Json_serializers.update_notebook_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateNotebook" ~service
      ~output_deserializer:Json_deserializers.update_notebook_output_of_yojson ~error_deserializer

  let request context (request : update_notebook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notebook_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotebookMetadata = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.athena#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notebook_metadata_input) -> [])
      ~input_serializer:(fun (request : update_notebook_metadata_input) ->
        Json_serializers.update_notebook_metadata_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateNotebookMetadata" ~service
      ~output_deserializer:Json_deserializers.update_notebook_metadata_output_of_yojson
      ~error_deserializer

  let request context (request : update_notebook_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notebook_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePreparedStatement = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.athena#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_prepared_statement_input) -> [])
      ~input_serializer:(fun (request : update_prepared_statement_input) ->
        Json_serializers.update_prepared_statement_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdatePreparedStatement" ~service
      ~output_deserializer:Json_deserializers.update_prepared_statement_output_of_yojson
      ~error_deserializer

  let request context (request : update_prepared_statement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_prepared_statement_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkGroup = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.athena#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.athena#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_work_group_input) -> [])
      ~input_serializer:(fun (request : update_work_group_input) ->
        Json_serializers.update_work_group_input_to_yojson request)
      ~shape_name:"AmazonAthena.UpdateWorkGroup" ~service
      ~output_deserializer:Json_deserializers.update_work_group_output_of_yojson ~error_deserializer

  let request context (request : update_work_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_work_group_input) =
    Smaws_Lib.Direct.call context operation request
end
