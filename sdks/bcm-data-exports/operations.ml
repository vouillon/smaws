open Types
open Service_metadata

module CreateExport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdataexports#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmdataexports#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_export_request) -> [])
      ~input_serializer:(fun (request : create_export_request) ->
        Json_serializers.create_export_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.CreateExport" ~service
      ~output_deserializer:Json_deserializers.create_export_response_of_yojson ~error_deserializer

  let request context (request : create_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExport = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : delete_export_request) -> [])
      ~input_serializer:(fun (request : delete_export_request) ->
        Json_serializers.delete_export_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.DeleteExport" ~service
      ~output_deserializer:Json_deserializers.delete_export_response_of_yojson ~error_deserializer

  let request context (request : delete_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : get_execution_request) -> [])
      ~input_serializer:(fun (request : get_execution_request) ->
        Json_serializers.get_execution_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.GetExecution" ~service
      ~output_deserializer:Json_deserializers.get_execution_response_of_yojson ~error_deserializer

  let request context (request : get_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetExport = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : get_export_request) -> [])
      ~input_serializer:(fun (request : get_export_request) ->
        Json_serializers.get_export_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.GetExport" ~service
      ~output_deserializer:Json_deserializers.get_export_response_of_yojson ~error_deserializer

  let request context (request : get_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTable = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : get_table_request) -> [])
      ~input_serializer:(fun (request : get_table_request) ->
        Json_serializers.get_table_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.GetTable" ~service
      ~output_deserializer:Json_deserializers.get_table_response_of_yojson ~error_deserializer

  let request context (request : get_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListExecutions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : list_executions_request) -> [])
      ~input_serializer:(fun (request : list_executions_request) ->
        Json_serializers.list_executions_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.ListExecutions" ~service
      ~output_deserializer:Json_deserializers.list_executions_response_of_yojson ~error_deserializer

  let request context (request : list_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_executions_request) (output : list_executions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_executions_response) =
    match output.executions with Some items -> items | None -> []
end

module ListExports = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : list_exports_request) -> [])
      ~input_serializer:(fun (request : list_exports_request) ->
        Json_serializers.list_exports_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.ListExports" ~service
      ~output_deserializer:Json_deserializers.list_exports_response_of_yojson ~error_deserializer

  let request context (request : list_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_exports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_exports_request) (output : list_exports_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_exports_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_exports_response) =
    match output.exports with Some items -> items | None -> []
end

module ListTables = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tables_request) -> [])
      ~input_serializer:(fun (request : list_tables_request) ->
        Json_serializers.list_tables_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.ListTables" ~service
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

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdataexports#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdataexports#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdataexports#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateExport = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdataexports#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdataexports#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdataexports#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdataexports#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : update_export_request) -> [])
      ~input_serializer:(fun (request : update_export_request) ->
        Json_serializers.update_export_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementDataExports.UpdateExport" ~service
      ~output_deserializer:Json_deserializers.update_export_response_of_yojson ~error_deserializer

  let request context (request : update_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_export_request) =
    Smaws_Lib.Direct.call context operation request
end
