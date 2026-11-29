open Types
open Service_metadata

module ActivatePipeline = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : activate_pipeline_input) -> [])
      ~input_serializer:(fun (request : activate_pipeline_input) ->
        Json_serializers.activate_pipeline_input_to_yojson request)
      ~shape_name:"DataPipeline.ActivatePipeline" ~service
      ~output_deserializer:Json_deserializers.activate_pipeline_output_of_yojson ~error_deserializer

  let request context (request : activate_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddTags = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_input) -> [])
      ~input_serializer:(fun (request : add_tags_input) ->
        Json_serializers.add_tags_input_to_yojson request)
      ~shape_name:"DataPipeline.AddTags" ~service
      ~output_deserializer:Json_deserializers.add_tags_output_of_yojson ~error_deserializer

  let request context (request : add_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePipeline = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_pipeline_input) -> [])
      ~input_serializer:(fun (request : create_pipeline_input) ->
        Json_serializers.create_pipeline_input_to_yojson request)
      ~shape_name:"DataPipeline.CreatePipeline" ~service
      ~output_deserializer:Json_deserializers.create_pipeline_output_of_yojson ~error_deserializer

  let request context (request : create_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivatePipeline = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deactivate_pipeline_input) -> [])
      ~input_serializer:(fun (request : deactivate_pipeline_input) ->
        Json_serializers.deactivate_pipeline_input_to_yojson request)
      ~shape_name:"DataPipeline.DeactivatePipeline" ~service
      ~output_deserializer:Json_deserializers.deactivate_pipeline_output_of_yojson
      ~error_deserializer

  let request context (request : deactivate_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePipeline = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_pipeline_input) -> [])
      ~input_serializer:(fun (request : delete_pipeline_input) ->
        Json_serializers.delete_pipeline_input_to_yojson request)
      ~shape_name:"DataPipeline.DeletePipeline" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_pipeline_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pipeline_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeObjects = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_objects_input) -> [])
      ~input_serializer:(fun (request : describe_objects_input) ->
        Json_serializers.describe_objects_input_to_yojson request)
      ~shape_name:"DataPipeline.DescribeObjects" ~service
      ~output_deserializer:Json_deserializers.describe_objects_output_of_yojson ~error_deserializer

  let request context (request : describe_objects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_objects_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_objects_input) (output : describe_objects_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_objects_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_objects_output) =
    match Some output.pipeline_objects with Some items -> items | None -> []
end

module DescribePipelines = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pipelines_input) -> [])
      ~input_serializer:(fun (request : describe_pipelines_input) ->
        Json_serializers.describe_pipelines_input_to_yojson request)
      ~shape_name:"DataPipeline.DescribePipelines" ~service
      ~output_deserializer:Json_deserializers.describe_pipelines_output_of_yojson
      ~error_deserializer

  let request context (request : describe_pipelines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pipelines_input) =
    Smaws_Lib.Direct.call context operation request
end

module EvaluateExpression = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | `TaskNotFoundException _ -> "com.amazonaws.datapipeline#TaskNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "TaskNotFoundException" ->
          `TaskNotFoundException (Json_deserializers.task_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : evaluate_expression_input) -> [])
      ~input_serializer:(fun (request : evaluate_expression_input) ->
        Json_serializers.evaluate_expression_input_to_yojson request)
      ~shape_name:"DataPipeline.EvaluateExpression" ~service
      ~output_deserializer:Json_deserializers.evaluate_expression_output_of_yojson
      ~error_deserializer

  let request context (request : evaluate_expression_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : evaluate_expression_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPipelineDefinition = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_pipeline_definition_input) -> [])
      ~input_serializer:(fun (request : get_pipeline_definition_input) ->
        Json_serializers.get_pipeline_definition_input_to_yojson request)
      ~shape_name:"DataPipeline.GetPipelineDefinition" ~service
      ~output_deserializer:Json_deserializers.get_pipeline_definition_output_of_yojson
      ~error_deserializer

  let request context (request : get_pipeline_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_pipeline_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelines = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipelines_input) -> [])
      ~input_serializer:(fun (request : list_pipelines_input) ->
        Json_serializers.list_pipelines_input_to_yojson request)
      ~shape_name:"DataPipeline.ListPipelines" ~service
      ~output_deserializer:Json_deserializers.list_pipelines_output_of_yojson ~error_deserializer

  let request context (request : list_pipelines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipelines_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipelines_input) (output : list_pipelines_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { marker = Some token });
    }

  let pages context (input : list_pipelines_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipelines_output) =
    match Some output.pipeline_id_list with Some items -> items | None -> []
end

module PollForTask = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `TaskNotFoundException _ -> "com.amazonaws.datapipeline#TaskNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TaskNotFoundException" ->
          `TaskNotFoundException (Json_deserializers.task_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : poll_for_task_input) -> [])
      ~input_serializer:(fun (request : poll_for_task_input) ->
        Json_serializers.poll_for_task_input_to_yojson request)
      ~shape_name:"DataPipeline.PollForTask" ~service
      ~output_deserializer:Json_deserializers.poll_for_task_output_of_yojson ~error_deserializer

  let request context (request : poll_for_task_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : poll_for_task_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutPipelineDefinition = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_pipeline_definition_input) -> [])
      ~input_serializer:(fun (request : put_pipeline_definition_input) ->
        Json_serializers.put_pipeline_definition_input_to_yojson request)
      ~shape_name:"DataPipeline.PutPipelineDefinition" ~service
      ~output_deserializer:Json_deserializers.put_pipeline_definition_output_of_yojson
      ~error_deserializer

  let request context (request : put_pipeline_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_pipeline_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryObjects = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : query_objects_input) -> [])
      ~input_serializer:(fun (request : query_objects_input) ->
        Json_serializers.query_objects_input_to_yojson request)
      ~shape_name:"DataPipeline.QueryObjects" ~service
      ~output_deserializer:Json_deserializers.query_objects_output_of_yojson ~error_deserializer

  let request context (request : query_objects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_objects_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : query_objects_input) (output : query_objects_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : query_objects_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : query_objects_output) =
    match output.ids with Some items -> items | None -> []
end

module RemoveTags = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_input) -> [])
      ~input_serializer:(fun (request : remove_tags_input) ->
        Json_serializers.remove_tags_input_to_yojson request)
      ~shape_name:"DataPipeline.RemoveTags" ~service
      ~output_deserializer:Json_deserializers.remove_tags_output_of_yojson ~error_deserializer

  let request context (request : remove_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module ReportTaskProgress = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | `TaskNotFoundException _ -> "com.amazonaws.datapipeline#TaskNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "TaskNotFoundException" ->
          `TaskNotFoundException (Json_deserializers.task_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : report_task_progress_input) -> [])
      ~input_serializer:(fun (request : report_task_progress_input) ->
        Json_serializers.report_task_progress_input_to_yojson request)
      ~shape_name:"DataPipeline.ReportTaskProgress" ~service
      ~output_deserializer:Json_deserializers.report_task_progress_output_of_yojson
      ~error_deserializer

  let request context (request : report_task_progress_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : report_task_progress_input) =
    Smaws_Lib.Direct.call context operation request
end

module ReportTaskRunnerHeartbeat = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : report_task_runner_heartbeat_input) -> [])
      ~input_serializer:(fun (request : report_task_runner_heartbeat_input) ->
        Json_serializers.report_task_runner_heartbeat_input_to_yojson request)
      ~shape_name:"DataPipeline.ReportTaskRunnerHeartbeat" ~service
      ~output_deserializer:Json_deserializers.report_task_runner_heartbeat_output_of_yojson
      ~error_deserializer

  let request context (request : report_task_runner_heartbeat_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : report_task_runner_heartbeat_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetStatus = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_status_input) -> [])
      ~input_serializer:(fun (request : set_status_input) ->
        Json_serializers.set_status_input_to_yojson request)
      ~shape_name:"DataPipeline.SetStatus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetTaskStatus = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | `TaskNotFoundException _ -> "com.amazonaws.datapipeline#TaskNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _, "TaskNotFoundException" ->
          `TaskNotFoundException (Json_deserializers.task_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_task_status_input) -> [])
      ~input_serializer:(fun (request : set_task_status_input) ->
        Json_serializers.set_task_status_input_to_yojson request)
      ~shape_name:"DataPipeline.SetTaskStatus" ~service
      ~output_deserializer:Json_deserializers.set_task_status_output_of_yojson ~error_deserializer

  let request context (request : set_task_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_task_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module ValidatePipelineDefinition = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.datapipeline#InternalServiceError"
    | `InvalidRequestException _ -> "com.amazonaws.datapipeline#InvalidRequestException"
    | `PipelineDeletedException _ -> "com.amazonaws.datapipeline#PipelineDeletedException"
    | `PipelineNotFoundException _ -> "com.amazonaws.datapipeline#PipelineNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "PipelineDeletedException" ->
          `PipelineDeletedException
            (Json_deserializers.pipeline_deleted_exception_of_yojson tree path)
      | _, "PipelineNotFoundException" ->
          `PipelineNotFoundException
            (Json_deserializers.pipeline_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : validate_pipeline_definition_input) -> [])
      ~input_serializer:(fun (request : validate_pipeline_definition_input) ->
        Json_serializers.validate_pipeline_definition_input_to_yojson request)
      ~shape_name:"DataPipeline.ValidatePipelineDefinition" ~service
      ~output_deserializer:Json_deserializers.validate_pipeline_definition_output_of_yojson
      ~error_deserializer

  let request context (request : validate_pipeline_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_pipeline_definition_input) =
    Smaws_Lib.Direct.call context operation request
end
