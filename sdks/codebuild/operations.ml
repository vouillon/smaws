open Types
open Service_metadata

module BatchDeleteBuilds = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_builds_input) -> [])
      ~input_serializer:(fun (request : batch_delete_builds_input) ->
        Json_serializers.batch_delete_builds_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchDeleteBuilds" ~service
      ~output_deserializer:Json_deserializers.batch_delete_builds_output_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_builds_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_builds_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetBuildBatches = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_build_batches_input) -> [])
      ~input_serializer:(fun (request : batch_get_build_batches_input) ->
        Json_serializers.batch_get_build_batches_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetBuildBatches" ~service
      ~output_deserializer:Json_deserializers.batch_get_build_batches_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_build_batches_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_build_batches_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetBuilds = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_builds_input) -> [])
      ~input_serializer:(fun (request : batch_get_builds_input) ->
        Json_serializers.batch_get_builds_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetBuilds" ~service
      ~output_deserializer:Json_deserializers.batch_get_builds_output_of_yojson ~error_deserializer

  let request context (request : batch_get_builds_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_builds_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetCommandExecutions = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_command_executions_input) -> [])
      ~input_serializer:(fun (request : batch_get_command_executions_input) ->
        Json_serializers.batch_get_command_executions_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetCommandExecutions" ~service
      ~output_deserializer:Json_deserializers.batch_get_command_executions_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_command_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_command_executions_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetFleets = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_fleets_input) -> [])
      ~input_serializer:(fun (request : batch_get_fleets_input) ->
        Json_serializers.batch_get_fleets_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetFleets" ~service
      ~output_deserializer:Json_deserializers.batch_get_fleets_output_of_yojson ~error_deserializer

  let request context (request : batch_get_fleets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_fleets_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetProjects = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_projects_input) -> [])
      ~input_serializer:(fun (request : batch_get_projects_input) ->
        Json_serializers.batch_get_projects_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetProjects" ~service
      ~output_deserializer:Json_deserializers.batch_get_projects_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_projects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_projects_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetReportGroups = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_report_groups_input) -> [])
      ~input_serializer:(fun (request : batch_get_report_groups_input) ->
        Json_serializers.batch_get_report_groups_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetReportGroups" ~service
      ~output_deserializer:Json_deserializers.batch_get_report_groups_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_report_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_report_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetReports = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_reports_input) -> [])
      ~input_serializer:(fun (request : batch_get_reports_input) ->
        Json_serializers.batch_get_reports_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetReports" ~service
      ~output_deserializer:Json_deserializers.batch_get_reports_output_of_yojson ~error_deserializer

  let request context (request : batch_get_reports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_reports_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetSandboxes = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_sandboxes_input) -> [])
      ~input_serializer:(fun (request : batch_get_sandboxes_input) ->
        Json_serializers.batch_get_sandboxes_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.BatchGetSandboxes" ~service
      ~output_deserializer:Json_deserializers.batch_get_sandboxes_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_sandboxes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_sandboxes_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleet = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.codebuild#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_fleet_input) -> [])
      ~input_serializer:(fun (request : create_fleet_input) ->
        Json_serializers.create_fleet_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.CreateFleet" ~service
      ~output_deserializer:Json_deserializers.create_fleet_output_of_yojson ~error_deserializer

  let request context (request : create_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProject = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.codebuild#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_project_input) -> [])
      ~input_serializer:(fun (request : create_project_input) ->
        Json_serializers.create_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.CreateProject" ~service
      ~output_deserializer:Json_deserializers.create_project_output_of_yojson ~error_deserializer

  let request context (request : create_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReportGroup = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.codebuild#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_report_group_input) -> [])
      ~input_serializer:(fun (request : create_report_group_input) ->
        Json_serializers.create_report_group_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.CreateReportGroup" ~service
      ~output_deserializer:Json_deserializers.create_report_group_output_of_yojson
      ~error_deserializer

  let request context (request : create_report_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_report_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWebhook = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `OAuthProviderException _ -> "com.amazonaws.codebuild#OAuthProviderException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.codebuild#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OAuthProviderException" ->
          `OAuthProviderException (Json_deserializers.o_auth_provider_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_webhook_input) -> [])
      ~input_serializer:(fun (request : create_webhook_input) ->
        Json_serializers.create_webhook_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.CreateWebhook" ~service
      ~output_deserializer:Json_deserializers.create_webhook_output_of_yojson ~error_deserializer

  let request context (request : create_webhook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_webhook_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBuildBatch = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_build_batch_input) -> [])
      ~input_serializer:(fun (request : delete_build_batch_input) ->
        Json_serializers.delete_build_batch_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteBuildBatch" ~service
      ~output_deserializer:Json_deserializers.delete_build_batch_output_of_yojson
      ~error_deserializer

  let request context (request : delete_build_batch_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_build_batch_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleet = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_fleet_input) -> [])
      ~input_serializer:(fun (request : delete_fleet_input) ->
        Json_serializers.delete_fleet_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteFleet" ~service
      ~output_deserializer:Json_deserializers.delete_fleet_output_of_yojson ~error_deserializer

  let request context (request : delete_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProject = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_input) -> [])
      ~input_serializer:(fun (request : delete_project_input) ->
        Json_serializers.delete_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteProject" ~service
      ~output_deserializer:Json_deserializers.delete_project_output_of_yojson ~error_deserializer

  let request context (request : delete_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_report_input) -> [])
      ~input_serializer:(fun (request : delete_report_input) ->
        Json_serializers.delete_report_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteReport" ~service
      ~output_deserializer:Json_deserializers.delete_report_output_of_yojson ~error_deserializer

  let request context (request : delete_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReportGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_report_group_input) -> [])
      ~input_serializer:(fun (request : delete_report_group_input) ->
        Json_serializers.delete_report_group_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteReportGroup" ~service
      ~output_deserializer:Json_deserializers.delete_report_group_output_of_yojson
      ~error_deserializer

  let request context (request : delete_report_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_report_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_input) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_input) ->
        Json_serializers.delete_resource_policy_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSourceCredentials = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_source_credentials_input) -> [])
      ~input_serializer:(fun (request : delete_source_credentials_input) ->
        Json_serializers.delete_source_credentials_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteSourceCredentials" ~service
      ~output_deserializer:Json_deserializers.delete_source_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : delete_source_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_source_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWebhook = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `OAuthProviderException _ -> "com.amazonaws.codebuild#OAuthProviderException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OAuthProviderException" ->
          `OAuthProviderException (Json_deserializers.o_auth_provider_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_webhook_input) -> [])
      ~input_serializer:(fun (request : delete_webhook_input) ->
        Json_serializers.delete_webhook_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DeleteWebhook" ~service
      ~output_deserializer:Json_deserializers.delete_webhook_output_of_yojson ~error_deserializer

  let request context (request : delete_webhook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_webhook_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCodeCoverages = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_code_coverages_input) -> [])
      ~input_serializer:(fun (request : describe_code_coverages_input) ->
        Json_serializers.describe_code_coverages_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DescribeCodeCoverages" ~service
      ~output_deserializer:Json_deserializers.describe_code_coverages_output_of_yojson
      ~error_deserializer

  let request context (request : describe_code_coverages_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_code_coverages_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_code_coverages_input) (output : describe_code_coverages_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_code_coverages_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_code_coverages_output) =
    match output.code_coverages with Some items -> items | None -> []
end

module DescribeTestCases = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_test_cases_input) -> [])
      ~input_serializer:(fun (request : describe_test_cases_input) ->
        Json_serializers.describe_test_cases_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.DescribeTestCases" ~service
      ~output_deserializer:Json_deserializers.describe_test_cases_output_of_yojson
      ~error_deserializer

  let request context (request : describe_test_cases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_test_cases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_test_cases_input) (output : describe_test_cases_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_test_cases_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_test_cases_output) =
    match output.test_cases with Some items -> items | None -> []
end

module GetReportGroupTrend = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_report_group_trend_input) -> [])
      ~input_serializer:(fun (request : get_report_group_trend_input) ->
        Json_serializers.get_report_group_trend_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.GetReportGroupTrend" ~service
      ~output_deserializer:Json_deserializers.get_report_group_trend_output_of_yojson
      ~error_deserializer

  let request context (request : get_report_group_trend_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_report_group_trend_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policy_input) -> [])
      ~input_serializer:(fun (request : get_resource_policy_input) ->
        Json_serializers.get_resource_policy_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportSourceCredentials = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.codebuild#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_source_credentials_input) -> [])
      ~input_serializer:(fun (request : import_source_credentials_input) ->
        Json_serializers.import_source_credentials_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ImportSourceCredentials" ~service
      ~output_deserializer:Json_deserializers.import_source_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : import_source_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_source_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module InvalidateProjectCache = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : invalidate_project_cache_input) -> [])
      ~input_serializer:(fun (request : invalidate_project_cache_input) ->
        Json_serializers.invalidate_project_cache_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.InvalidateProjectCache" ~service
      ~output_deserializer:Json_deserializers.invalidate_project_cache_output_of_yojson
      ~error_deserializer

  let request context (request : invalidate_project_cache_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : invalidate_project_cache_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListBuildBatches = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_build_batches_input) -> [])
      ~input_serializer:(fun (request : list_build_batches_input) ->
        Json_serializers.list_build_batches_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListBuildBatches" ~service
      ~output_deserializer:Json_deserializers.list_build_batches_output_of_yojson
      ~error_deserializer

  let request context (request : list_build_batches_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_build_batches_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_build_batches_input) (output : list_build_batches_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_build_batches_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_build_batches_output) =
    match output.ids with Some items -> items | None -> []
end

module ListBuildBatchesForProject = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_build_batches_for_project_input) -> [])
      ~input_serializer:(fun (request : list_build_batches_for_project_input) ->
        Json_serializers.list_build_batches_for_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListBuildBatchesForProject" ~service
      ~output_deserializer:Json_deserializers.list_build_batches_for_project_output_of_yojson
      ~error_deserializer

  let request context (request : list_build_batches_for_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_build_batches_for_project_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_build_batches_for_project_input)
          (output : list_build_batches_for_project_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_build_batches_for_project_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_build_batches_for_project_output) =
    match output.ids with Some items -> items | None -> []
end

module ListBuilds = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_builds_input) -> [])
      ~input_serializer:(fun (request : list_builds_input) ->
        Json_serializers.list_builds_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListBuilds" ~service
      ~output_deserializer:Json_deserializers.list_builds_output_of_yojson ~error_deserializer

  let request context (request : list_builds_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_builds_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_builds_input) (output : list_builds_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_builds_input) = Smaws_Lib.Direct.pages context paginator input
  let items (output : list_builds_output) = match output.ids with Some items -> items | None -> []
end

module ListBuildsForProject = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_builds_for_project_input) -> [])
      ~input_serializer:(fun (request : list_builds_for_project_input) ->
        Json_serializers.list_builds_for_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListBuildsForProject" ~service
      ~output_deserializer:Json_deserializers.list_builds_for_project_output_of_yojson
      ~error_deserializer

  let request context (request : list_builds_for_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_builds_for_project_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_builds_for_project_input) (output : list_builds_for_project_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_builds_for_project_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_builds_for_project_output) =
    match output.ids with Some items -> items | None -> []
end

module ListCommandExecutionsForSandbox = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_command_executions_for_sandbox_input) -> [])
      ~input_serializer:(fun (request : list_command_executions_for_sandbox_input) ->
        Json_serializers.list_command_executions_for_sandbox_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListCommandExecutionsForSandbox" ~service
      ~output_deserializer:Json_deserializers.list_command_executions_for_sandbox_output_of_yojson
      ~error_deserializer

  let request context (request : list_command_executions_for_sandbox_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_command_executions_for_sandbox_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_command_executions_for_sandbox_input)
          (output : list_command_executions_for_sandbox_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_command_executions_for_sandbox_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_command_executions_for_sandbox_output) =
    match output.command_executions with Some items -> items | None -> []
end

module ListCuratedEnvironmentImages = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_curated_environment_images_input) -> [])
      ~input_serializer:(fun (request : list_curated_environment_images_input) ->
        Json_serializers.list_curated_environment_images_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListCuratedEnvironmentImages" ~service
      ~output_deserializer:Json_deserializers.list_curated_environment_images_output_of_yojson
      ~error_deserializer

  let request context (request : list_curated_environment_images_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_curated_environment_images_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListFleets = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fleets_input) -> [])
      ~input_serializer:(fun (request : list_fleets_input) ->
        Json_serializers.list_fleets_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListFleets" ~service
      ~output_deserializer:Json_deserializers.list_fleets_output_of_yojson ~error_deserializer

  let request context (request : list_fleets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fleets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fleets_input) (output : list_fleets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fleets_input) = Smaws_Lib.Direct.pages context paginator input
end

module ListProjects = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_projects_input) -> [])
      ~input_serializer:(fun (request : list_projects_input) ->
        Json_serializers.list_projects_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListProjects" ~service
      ~output_deserializer:Json_deserializers.list_projects_output_of_yojson ~error_deserializer

  let request context (request : list_projects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_projects_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_projects_input) (output : list_projects_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_projects_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_projects_output) =
    match output.projects with Some items -> items | None -> []
end

module ListReportGroups = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_report_groups_input) -> [])
      ~input_serializer:(fun (request : list_report_groups_input) ->
        Json_serializers.list_report_groups_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListReportGroups" ~service
      ~output_deserializer:Json_deserializers.list_report_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_report_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_report_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_report_groups_input) (output : list_report_groups_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_report_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_report_groups_output) =
    match output.report_groups with Some items -> items | None -> []
end

module ListReports = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_reports_input) -> [])
      ~input_serializer:(fun (request : list_reports_input) ->
        Json_serializers.list_reports_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListReports" ~service
      ~output_deserializer:Json_deserializers.list_reports_output_of_yojson ~error_deserializer

  let request context (request : list_reports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_reports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_reports_input) (output : list_reports_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_reports_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_reports_output) =
    match output.reports with Some items -> items | None -> []
end

module ListReportsForReportGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_reports_for_report_group_input) -> [])
      ~input_serializer:(fun (request : list_reports_for_report_group_input) ->
        Json_serializers.list_reports_for_report_group_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListReportsForReportGroup" ~service
      ~output_deserializer:Json_deserializers.list_reports_for_report_group_output_of_yojson
      ~error_deserializer

  let request context (request : list_reports_for_report_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_reports_for_report_group_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_reports_for_report_group_input)
          (output : list_reports_for_report_group_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_reports_for_report_group_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_reports_for_report_group_output) =
    match output.reports with Some items -> items | None -> []
end

module ListSandboxes = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sandboxes_input) -> [])
      ~input_serializer:(fun (request : list_sandboxes_input) ->
        Json_serializers.list_sandboxes_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListSandboxes" ~service
      ~output_deserializer:Json_deserializers.list_sandboxes_output_of_yojson ~error_deserializer

  let request context (request : list_sandboxes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sandboxes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sandboxes_input) (output : list_sandboxes_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sandboxes_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_sandboxes_output) =
    match output.ids with Some items -> items | None -> []
end

module ListSandboxesForProject = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sandboxes_for_project_input) -> [])
      ~input_serializer:(fun (request : list_sandboxes_for_project_input) ->
        Json_serializers.list_sandboxes_for_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListSandboxesForProject" ~service
      ~output_deserializer:Json_deserializers.list_sandboxes_for_project_output_of_yojson
      ~error_deserializer

  let request context (request : list_sandboxes_for_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sandboxes_for_project_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sandboxes_for_project_input)
          (output : list_sandboxes_for_project_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sandboxes_for_project_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_sandboxes_for_project_output) =
    match output.ids with Some items -> items | None -> []
end

module ListSharedProjects = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_shared_projects_input) -> [])
      ~input_serializer:(fun (request : list_shared_projects_input) ->
        Json_serializers.list_shared_projects_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListSharedProjects" ~service
      ~output_deserializer:Json_deserializers.list_shared_projects_output_of_yojson
      ~error_deserializer

  let request context (request : list_shared_projects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_shared_projects_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_shared_projects_input) (output : list_shared_projects_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_shared_projects_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_shared_projects_output) =
    match output.projects with Some items -> items | None -> []
end

module ListSharedReportGroups = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_shared_report_groups_input) -> [])
      ~input_serializer:(fun (request : list_shared_report_groups_input) ->
        Json_serializers.list_shared_report_groups_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListSharedReportGroups" ~service
      ~output_deserializer:Json_deserializers.list_shared_report_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_shared_report_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_shared_report_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_shared_report_groups_input)
          (output : list_shared_report_groups_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_shared_report_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_shared_report_groups_output) =
    match output.report_groups with Some items -> items | None -> []
end

module ListSourceCredentials = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_source_credentials_input) -> [])
      ~input_serializer:(fun (request : list_source_credentials_input) ->
        Json_serializers.list_source_credentials_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.ListSourceCredentials" ~service
      ~output_deserializer:Json_deserializers.list_source_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : list_source_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_source_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_input) -> [])
      ~input_serializer:(fun (request : put_resource_policy_input) ->
        Json_serializers.put_resource_policy_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RetryBuild = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retry_build_input) -> [])
      ~input_serializer:(fun (request : retry_build_input) ->
        Json_serializers.retry_build_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.RetryBuild" ~service
      ~output_deserializer:Json_deserializers.retry_build_output_of_yojson ~error_deserializer

  let request context (request : retry_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retry_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module RetryBuildBatch = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retry_build_batch_input) -> [])
      ~input_serializer:(fun (request : retry_build_batch_input) ->
        Json_serializers.retry_build_batch_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.RetryBuildBatch" ~service
      ~output_deserializer:Json_deserializers.retry_build_batch_output_of_yojson ~error_deserializer

  let request context (request : retry_build_batch_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retry_build_batch_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartBuild = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_build_input) -> [])
      ~input_serializer:(fun (request : start_build_input) ->
        Json_serializers.start_build_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StartBuild" ~service
      ~output_deserializer:Json_deserializers.start_build_output_of_yojson ~error_deserializer

  let request context (request : start_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartBuildBatch = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_build_batch_input) -> [])
      ~input_serializer:(fun (request : start_build_batch_input) ->
        Json_serializers.start_build_batch_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StartBuildBatch" ~service
      ~output_deserializer:Json_deserializers.start_build_batch_output_of_yojson ~error_deserializer

  let request context (request : start_build_batch_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_build_batch_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartCommandExecution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_command_execution_input) -> [])
      ~input_serializer:(fun (request : start_command_execution_input) ->
        Json_serializers.start_command_execution_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StartCommandExecution" ~service
      ~output_deserializer:Json_deserializers.start_command_execution_output_of_yojson
      ~error_deserializer

  let request context (request : start_command_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_command_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartSandbox = struct
  let error_to_string = function
    | `AccountSuspendedException _ -> "com.amazonaws.codebuild#AccountSuspendedException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountSuspendedException" ->
          `AccountSuspendedException
            (Json_deserializers.account_suspended_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_sandbox_input) -> [])
      ~input_serializer:(fun (request : start_sandbox_input) ->
        Json_serializers.start_sandbox_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StartSandbox" ~service
      ~output_deserializer:Json_deserializers.start_sandbox_output_of_yojson ~error_deserializer

  let request context (request : start_sandbox_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_sandbox_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartSandboxConnection = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_sandbox_connection_input) -> [])
      ~input_serializer:(fun (request : start_sandbox_connection_input) ->
        Json_serializers.start_sandbox_connection_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StartSandboxConnection" ~service
      ~output_deserializer:Json_deserializers.start_sandbox_connection_output_of_yojson
      ~error_deserializer

  let request context (request : start_sandbox_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_sandbox_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopBuild = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_build_input) -> [])
      ~input_serializer:(fun (request : stop_build_input) ->
        Json_serializers.stop_build_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StopBuild" ~service
      ~output_deserializer:Json_deserializers.stop_build_output_of_yojson ~error_deserializer

  let request context (request : stop_build_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_build_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopBuildBatch = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_build_batch_input) -> [])
      ~input_serializer:(fun (request : stop_build_batch_input) ->
        Json_serializers.stop_build_batch_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StopBuildBatch" ~service
      ~output_deserializer:Json_deserializers.stop_build_batch_output_of_yojson ~error_deserializer

  let request context (request : stop_build_batch_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_build_batch_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopSandbox = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_sandbox_input) -> [])
      ~input_serializer:(fun (request : stop_sandbox_input) ->
        Json_serializers.stop_sandbox_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.StopSandbox" ~service
      ~output_deserializer:Json_deserializers.stop_sandbox_output_of_yojson ~error_deserializer

  let request context (request : stop_sandbox_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_sandbox_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFleet = struct
  let error_to_string = function
    | `AccountLimitExceededException _ -> "com.amazonaws.codebuild#AccountLimitExceededException"
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccountLimitExceededException" ->
          `AccountLimitExceededException
            (Json_deserializers.account_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_fleet_input) -> [])
      ~input_serializer:(fun (request : update_fleet_input) ->
        Json_serializers.update_fleet_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.UpdateFleet" ~service
      ~output_deserializer:Json_deserializers.update_fleet_output_of_yojson ~error_deserializer

  let request context (request : update_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProject = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_project_input) -> [])
      ~input_serializer:(fun (request : update_project_input) ->
        Json_serializers.update_project_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.UpdateProject" ~service
      ~output_deserializer:Json_deserializers.update_project_output_of_yojson ~error_deserializer

  let request context (request : update_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProjectVisibility = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_project_visibility_input) -> [])
      ~input_serializer:(fun (request : update_project_visibility_input) ->
        Json_serializers.update_project_visibility_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.UpdateProjectVisibility" ~service
      ~output_deserializer:Json_deserializers.update_project_visibility_output_of_yojson
      ~error_deserializer

  let request context (request : update_project_visibility_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_project_visibility_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateReportGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_report_group_input) -> [])
      ~input_serializer:(fun (request : update_report_group_input) ->
        Json_serializers.update_report_group_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.UpdateReportGroup" ~service
      ~output_deserializer:Json_deserializers.update_report_group_output_of_yojson
      ~error_deserializer

  let request context (request : update_report_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_report_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWebhook = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.codebuild#InvalidInputException"
    | `OAuthProviderException _ -> "com.amazonaws.codebuild#OAuthProviderException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codebuild#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OAuthProviderException" ->
          `OAuthProviderException (Json_deserializers.o_auth_provider_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_webhook_input) -> [])
      ~input_serializer:(fun (request : update_webhook_input) ->
        Json_serializers.update_webhook_input_to_yojson request)
      ~shape_name:"CodeBuild_20161006.UpdateWebhook" ~service
      ~output_deserializer:Json_deserializers.update_webhook_output_of_yojson ~error_deserializer

  let request context (request : update_webhook_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_webhook_input) =
    Smaws_Lib.Direct.call context operation request
end
