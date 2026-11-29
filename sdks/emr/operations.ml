open Types
open Service_metadata

module AddInstanceFleet = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : add_instance_fleet_input) -> [])
      ~input_serializer:(fun (request : add_instance_fleet_input) ->
        Json_serializers.add_instance_fleet_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.AddInstanceFleet" ~service
      ~output_deserializer:Json_deserializers.add_instance_fleet_output_of_yojson
      ~error_deserializer

  let request context (request : add_instance_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_instance_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddInstanceGroups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_instance_groups_input) -> [])
      ~input_serializer:(fun (request : add_instance_groups_input) ->
        Json_serializers.add_instance_groups_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.AddInstanceGroups" ~service
      ~output_deserializer:Json_deserializers.add_instance_groups_output_of_yojson
      ~error_deserializer

  let request context (request : add_instance_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_instance_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddJobFlowSteps = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_job_flow_steps_input) -> [])
      ~input_serializer:(fun (request : add_job_flow_steps_input) ->
        Json_serializers.add_job_flow_steps_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.AddJobFlowSteps" ~service
      ~output_deserializer:Json_deserializers.add_job_flow_steps_output_of_yojson
      ~error_deserializer

  let request context (request : add_job_flow_steps_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_job_flow_steps_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddTags = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : add_tags_input) -> [])
      ~input_serializer:(fun (request : add_tags_input) ->
        Json_serializers.add_tags_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.AddTags" ~service
      ~output_deserializer:Json_deserializers.add_tags_output_of_yojson ~error_deserializer

  let request context (request : add_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelSteps = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_steps_input) -> [])
      ~input_serializer:(fun (request : cancel_steps_input) ->
        Json_serializers.cancel_steps_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.CancelSteps" ~service
      ~output_deserializer:Json_deserializers.cancel_steps_output_of_yojson ~error_deserializer

  let request context (request : cancel_steps_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_steps_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePersistentAppUI = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : create_persistent_app_ui_input) -> [])
      ~input_serializer:(fun (request : create_persistent_app_ui_input) ->
        Json_serializers.create_persistent_app_ui_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.CreatePersistentAppUI" ~service
      ~output_deserializer:Json_deserializers.create_persistent_app_ui_output_of_yojson
      ~error_deserializer

  let request context (request : create_persistent_app_ui_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_persistent_app_ui_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecurityConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : create_security_configuration_input) -> [])
      ~input_serializer:(fun (request : create_security_configuration_input) ->
        Json_serializers.create_security_configuration_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.CreateSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_security_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : create_security_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_security_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStudio = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : create_studio_input) -> [])
      ~input_serializer:(fun (request : create_studio_input) ->
        Json_serializers.create_studio_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.CreateStudio" ~service
      ~output_deserializer:Json_deserializers.create_studio_output_of_yojson ~error_deserializer

  let request context (request : create_studio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_studio_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStudioSessionMapping = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_studio_session_mapping_input) -> [])
      ~input_serializer:(fun (request : create_studio_session_mapping_input) ->
        Json_serializers.create_studio_session_mapping_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.CreateStudioSessionMapping" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_studio_session_mapping_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_studio_session_mapping_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecurityConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : delete_security_configuration_input) -> [])
      ~input_serializer:(fun (request : delete_security_configuration_input) ->
        Json_serializers.delete_security_configuration_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DeleteSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_security_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : delete_security_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_security_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStudio = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : delete_studio_input) -> [])
      ~input_serializer:(fun (request : delete_studio_input) ->
        Json_serializers.delete_studio_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DeleteStudio" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_studio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_studio_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStudioSessionMapping = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_studio_session_mapping_input) -> [])
      ~input_serializer:(fun (request : delete_studio_session_mapping_input) ->
        Json_serializers.delete_studio_session_mapping_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DeleteStudioSessionMapping" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_studio_session_mapping_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_studio_session_mapping_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCluster = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_cluster_input) -> [])
      ~input_serializer:(fun (request : describe_cluster_input) ->
        Json_serializers.describe_cluster_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeCluster" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_output_of_yojson ~error_deserializer

  let request context (request : describe_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeJobFlows = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_job_flows_input) -> [])
      ~input_serializer:(fun (request : describe_job_flows_input) ->
        Json_serializers.describe_job_flows_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeJobFlows" ~service
      ~output_deserializer:Json_deserializers.describe_job_flows_output_of_yojson
      ~error_deserializer

  let request context (request : describe_job_flows_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_job_flows_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNotebookExecution = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_notebook_execution_input) -> [])
      ~input_serializer:(fun (request : describe_notebook_execution_input) ->
        Json_serializers.describe_notebook_execution_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeNotebookExecution" ~service
      ~output_deserializer:Json_deserializers.describe_notebook_execution_output_of_yojson
      ~error_deserializer

  let request context (request : describe_notebook_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notebook_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePersistentAppUI = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_persistent_app_ui_input) -> [])
      ~input_serializer:(fun (request : describe_persistent_app_ui_input) ->
        Json_serializers.describe_persistent_app_ui_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribePersistentAppUI" ~service
      ~output_deserializer:Json_deserializers.describe_persistent_app_ui_output_of_yojson
      ~error_deserializer

  let request context (request : describe_persistent_app_ui_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_persistent_app_ui_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReleaseLabel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_release_label_input) -> [])
      ~input_serializer:(fun (request : describe_release_label_input) ->
        Json_serializers.describe_release_label_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeReleaseLabel" ~service
      ~output_deserializer:Json_deserializers.describe_release_label_output_of_yojson
      ~error_deserializer

  let request context (request : describe_release_label_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_release_label_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_security_configuration_input) -> [])
      ~input_serializer:(fun (request : describe_security_configuration_input) ->
        Json_serializers.describe_security_configuration_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_security_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : describe_security_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStep = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_step_input) -> [])
      ~input_serializer:(fun (request : describe_step_input) ->
        Json_serializers.describe_step_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeStep" ~service
      ~output_deserializer:Json_deserializers.describe_step_output_of_yojson ~error_deserializer

  let request context (request : describe_step_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_step_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStudio = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : describe_studio_input) -> [])
      ~input_serializer:(fun (request : describe_studio_input) ->
        Json_serializers.describe_studio_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.DescribeStudio" ~service
      ~output_deserializer:Json_deserializers.describe_studio_output_of_yojson ~error_deserializer

  let request context (request : describe_studio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_studio_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutoTerminationPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_auto_termination_policy_input) -> [])
      ~input_serializer:(fun (request : get_auto_termination_policy_input) ->
        Json_serializers.get_auto_termination_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetAutoTerminationPolicy" ~service
      ~output_deserializer:Json_deserializers.get_auto_termination_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_auto_termination_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_auto_termination_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBlockPublicAccessConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : get_block_public_access_configuration_input) -> [])
      ~input_serializer:(fun (request : get_block_public_access_configuration_input) ->
        Json_serializers.get_block_public_access_configuration_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetBlockPublicAccessConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_block_public_access_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : get_block_public_access_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_block_public_access_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetClusterSessionCredentials = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cluster_session_credentials_input) -> [])
      ~input_serializer:(fun (request : get_cluster_session_credentials_input) ->
        Json_serializers.get_cluster_session_credentials_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetClusterSessionCredentials" ~service
      ~output_deserializer:Json_deserializers.get_cluster_session_credentials_output_of_yojson
      ~error_deserializer

  let request context (request : get_cluster_session_credentials_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cluster_session_credentials_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetManagedScalingPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_managed_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : get_managed_scaling_policy_input) ->
        Json_serializers.get_managed_scaling_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetManagedScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.get_managed_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_managed_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_managed_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOnClusterAppUIPresignedURL = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_on_cluster_app_ui_presigned_url_input) -> [])
      ~input_serializer:(fun (request : get_on_cluster_app_ui_presigned_url_input) ->
        Json_serializers.get_on_cluster_app_ui_presigned_url_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetOnClusterAppUIPresignedURL" ~service
      ~output_deserializer:Json_deserializers.get_on_cluster_app_ui_presigned_url_output_of_yojson
      ~error_deserializer

  let request context (request : get_on_cluster_app_ui_presigned_url_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_on_cluster_app_ui_presigned_url_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPersistentAppUIPresignedURL = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_persistent_app_ui_presigned_url_input) -> [])
      ~input_serializer:(fun (request : get_persistent_app_ui_presigned_url_input) ->
        Json_serializers.get_persistent_app_ui_presigned_url_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetPersistentAppUIPresignedURL" ~service
      ~output_deserializer:Json_deserializers.get_persistent_app_ui_presigned_url_output_of_yojson
      ~error_deserializer

  let request context (request : get_persistent_app_ui_presigned_url_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_persistent_app_ui_presigned_url_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : get_session_input) -> [])
      ~input_serializer:(fun (request : get_session_input) ->
        Json_serializers.get_session_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetSession" ~service
      ~output_deserializer:Json_deserializers.get_session_output_of_yojson ~error_deserializer

  let request context (request : get_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSessionEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : get_session_endpoint_input) -> [])
      ~input_serializer:(fun (request : get_session_endpoint_input) ->
        Json_serializers.get_session_endpoint_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetSessionEndpoint" ~service
      ~output_deserializer:Json_deserializers.get_session_endpoint_output_of_yojson
      ~error_deserializer

  let request context (request : get_session_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetStudioSessionMapping = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_studio_session_mapping_input) -> [])
      ~input_serializer:(fun (request : get_studio_session_mapping_input) ->
        Json_serializers.get_studio_session_mapping_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.GetStudioSessionMapping" ~service
      ~output_deserializer:Json_deserializers.get_studio_session_mapping_output_of_yojson
      ~error_deserializer

  let request context (request : get_studio_session_mapping_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_studio_session_mapping_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListBootstrapActions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_bootstrap_actions_input) -> [])
      ~input_serializer:(fun (request : list_bootstrap_actions_input) ->
        Json_serializers.list_bootstrap_actions_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListBootstrapActions" ~service
      ~output_deserializer:Json_deserializers.list_bootstrap_actions_output_of_yojson
      ~error_deserializer

  let request context (request : list_bootstrap_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bootstrap_actions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bootstrap_actions_input) (output : list_bootstrap_actions_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_bootstrap_actions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bootstrap_actions_output) =
    match output.bootstrap_actions with Some items -> items | None -> []
end

module ListClusters = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_clusters_input) -> [])
      ~input_serializer:(fun (request : list_clusters_input) ->
        Json_serializers.list_clusters_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListClusters" ~service
      ~output_deserializer:Json_deserializers.list_clusters_output_of_yojson ~error_deserializer

  let request context (request : list_clusters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_clusters_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_clusters_input) (output : list_clusters_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_clusters_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_clusters_output) =
    match output.clusters with Some items -> items | None -> []
end

module ListInstanceFleets = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_instance_fleets_input) -> [])
      ~input_serializer:(fun (request : list_instance_fleets_input) ->
        Json_serializers.list_instance_fleets_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListInstanceFleets" ~service
      ~output_deserializer:Json_deserializers.list_instance_fleets_output_of_yojson
      ~error_deserializer

  let request context (request : list_instance_fleets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_fleets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_fleets_input) (output : list_instance_fleets_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instance_fleets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_fleets_output) =
    match output.instance_fleets with Some items -> items | None -> []
end

module ListInstanceGroups = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_instance_groups_input) -> [])
      ~input_serializer:(fun (request : list_instance_groups_input) ->
        Json_serializers.list_instance_groups_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListInstanceGroups" ~service
      ~output_deserializer:Json_deserializers.list_instance_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_instance_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_groups_input) (output : list_instance_groups_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instance_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_groups_output) =
    match output.instance_groups with Some items -> items | None -> []
end

module ListInstances = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_instances_input) -> [])
      ~input_serializer:(fun (request : list_instances_input) ->
        Json_serializers.list_instances_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListInstances" ~service
      ~output_deserializer:Json_deserializers.list_instances_output_of_yojson ~error_deserializer

  let request context (request : list_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instances_input) (output : list_instances_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instances_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instances_output) =
    match output.instances with Some items -> items | None -> []
end

module ListNotebookExecutions = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_notebook_executions_input) -> [])
      ~input_serializer:(fun (request : list_notebook_executions_input) ->
        Json_serializers.list_notebook_executions_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListNotebookExecutions" ~service
      ~output_deserializer:Json_deserializers.list_notebook_executions_output_of_yojson
      ~error_deserializer

  let request context (request : list_notebook_executions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notebook_executions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_notebook_executions_input) (output : list_notebook_executions_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_notebook_executions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_notebook_executions_output) =
    match output.notebook_executions with Some items -> items | None -> []
end

module ListReleaseLabels = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_release_labels_input) -> [])
      ~input_serializer:(fun (request : list_release_labels_input) ->
        Json_serializers.list_release_labels_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListReleaseLabels" ~service
      ~output_deserializer:Json_deserializers.list_release_labels_output_of_yojson
      ~error_deserializer

  let request context (request : list_release_labels_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_release_labels_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_release_labels_input) (output : list_release_labels_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_release_labels_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListSecurityConfigurations = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_security_configurations_input) -> [])
      ~input_serializer:(fun (request : list_security_configurations_input) ->
        Json_serializers.list_security_configurations_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListSecurityConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_security_configurations_output_of_yojson
      ~error_deserializer

  let request context (request : list_security_configurations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_security_configurations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_security_configurations_input)
          (output : list_security_configurations_output)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { marker = Some token });
    }

  let pages context (input : list_security_configurations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_security_configurations_output) =
    match output.security_configurations with Some items -> items | None -> []
end

module ListSessions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_sessions_input) -> [])
      ~input_serializer:(fun (request : list_sessions_input) ->
        Json_serializers.list_sessions_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListSessions" ~service
      ~output_deserializer:Json_deserializers.list_sessions_output_of_yojson ~error_deserializer

  let request context (request : list_sessions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sessions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sessions_input) (output : list_sessions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sessions_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_sessions_output) =
    match output.sessions with Some items -> items | None -> []
end

module ListSteps = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_steps_input) -> [])
      ~input_serializer:(fun (request : list_steps_input) ->
        Json_serializers.list_steps_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListSteps" ~service
      ~output_deserializer:Json_deserializers.list_steps_output_of_yojson ~error_deserializer

  let request context (request : list_steps_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_steps_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_steps_input) (output : list_steps_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_steps_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_steps_output) =
    match output.steps with Some items -> items | None -> []
end

module ListStudioSessionMappings = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_studio_session_mappings_input) -> [])
      ~input_serializer:(fun (request : list_studio_session_mappings_input) ->
        Json_serializers.list_studio_session_mappings_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListStudioSessionMappings" ~service
      ~output_deserializer:Json_deserializers.list_studio_session_mappings_output_of_yojson
      ~error_deserializer

  let request context (request : list_studio_session_mappings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_studio_session_mappings_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_studio_session_mappings_input)
          (output : list_studio_session_mappings_output)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_studio_session_mappings_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_studio_session_mappings_output) =
    match output.session_mappings with Some items -> items | None -> []
end

module ListStudios = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_studios_input) -> [])
      ~input_serializer:(fun (request : list_studios_input) ->
        Json_serializers.list_studios_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListStudios" ~service
      ~output_deserializer:Json_deserializers.list_studios_output_of_yojson ~error_deserializer

  let request context (request : list_studios_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_studios_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_studios_input) (output : list_studios_output) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { marker = Some token });
    }

  let pages context (input : list_studios_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_studios_output) =
    match output.studios with Some items -> items | None -> []
end

module ListSupportedInstanceTypes = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : list_supported_instance_types_input) -> [])
      ~input_serializer:(fun (request : list_supported_instance_types_input) ->
        Json_serializers.list_supported_instance_types_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ListSupportedInstanceTypes" ~service
      ~output_deserializer:Json_deserializers.list_supported_instance_types_output_of_yojson
      ~error_deserializer

  let request context (request : list_supported_instance_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_supported_instance_types_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_supported_instance_types_input)
          (output : list_supported_instance_types_output)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_supported_instance_types_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ModifyCluster = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_cluster_input) -> [])
      ~input_serializer:(fun (request : modify_cluster_input) ->
        Json_serializers.modify_cluster_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ModifyCluster" ~service
      ~output_deserializer:Json_deserializers.modify_cluster_output_of_yojson ~error_deserializer

  let request context (request : modify_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceFleet = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : modify_instance_fleet_input) -> [])
      ~input_serializer:(fun (request : modify_instance_fleet_input) ->
        Json_serializers.modify_instance_fleet_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ModifyInstanceFleet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : modify_instance_fleet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_fleet_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceGroups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_instance_groups_input) -> [])
      ~input_serializer:(fun (request : modify_instance_groups_input) ->
        Json_serializers.modify_instance_groups_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.ModifyInstanceGroups" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : modify_instance_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutAutoScalingPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_auto_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : put_auto_scaling_policy_input) ->
        Json_serializers.put_auto_scaling_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.PutAutoScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.put_auto_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_auto_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_auto_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutAutoTerminationPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_auto_termination_policy_input) -> [])
      ~input_serializer:(fun (request : put_auto_termination_policy_input) ->
        Json_serializers.put_auto_termination_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.PutAutoTerminationPolicy" ~service
      ~output_deserializer:Json_deserializers.put_auto_termination_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_auto_termination_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_auto_termination_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutBlockPublicAccessConfiguration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : put_block_public_access_configuration_input) -> [])
      ~input_serializer:(fun (request : put_block_public_access_configuration_input) ->
        Json_serializers.put_block_public_access_configuration_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.PutBlockPublicAccessConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_block_public_access_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : put_block_public_access_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_block_public_access_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutManagedScalingPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_managed_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : put_managed_scaling_policy_input) ->
        Json_serializers.put_managed_scaling_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.PutManagedScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.put_managed_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_managed_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_managed_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveAutoScalingPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_auto_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : remove_auto_scaling_policy_input) ->
        Json_serializers.remove_auto_scaling_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.RemoveAutoScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.remove_auto_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : remove_auto_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_auto_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveAutoTerminationPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_auto_termination_policy_input) -> [])
      ~input_serializer:(fun (request : remove_auto_termination_policy_input) ->
        Json_serializers.remove_auto_termination_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.RemoveAutoTerminationPolicy" ~service
      ~output_deserializer:Json_deserializers.remove_auto_termination_policy_output_of_yojson
      ~error_deserializer

  let request context (request : remove_auto_termination_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_auto_termination_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveManagedScalingPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_managed_scaling_policy_input) -> [])
      ~input_serializer:(fun (request : remove_managed_scaling_policy_input) ->
        Json_serializers.remove_managed_scaling_policy_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.RemoveManagedScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.remove_managed_scaling_policy_output_of_yojson
      ~error_deserializer

  let request context (request : remove_managed_scaling_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_managed_scaling_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTags = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : remove_tags_input) -> [])
      ~input_serializer:(fun (request : remove_tags_input) ->
        Json_serializers.remove_tags_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.RemoveTags" ~service
      ~output_deserializer:Json_deserializers.remove_tags_output_of_yojson ~error_deserializer

  let request context (request : remove_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module RunJobFlow = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : run_job_flow_input) -> [])
      ~input_serializer:(fun (request : run_job_flow_input) ->
        Json_serializers.run_job_flow_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.RunJobFlow" ~service
      ~output_deserializer:Json_deserializers.run_job_flow_output_of_yojson ~error_deserializer

  let request context (request : run_job_flow_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : run_job_flow_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetKeepJobFlowAliveWhenNoSteps = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_keep_job_flow_alive_when_no_steps_input) -> [])
      ~input_serializer:(fun (request : set_keep_job_flow_alive_when_no_steps_input) ->
        Json_serializers.set_keep_job_flow_alive_when_no_steps_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.SetKeepJobFlowAliveWhenNoSteps" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_keep_job_flow_alive_when_no_steps_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_keep_job_flow_alive_when_no_steps_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetTerminationProtection = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_termination_protection_input) -> [])
      ~input_serializer:(fun (request : set_termination_protection_input) ->
        Json_serializers.set_termination_protection_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.SetTerminationProtection" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_termination_protection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_termination_protection_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetUnhealthyNodeReplacement = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_unhealthy_node_replacement_input) -> [])
      ~input_serializer:(fun (request : set_unhealthy_node_replacement_input) ->
        Json_serializers.set_unhealthy_node_replacement_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.SetUnhealthyNodeReplacement" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_unhealthy_node_replacement_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_unhealthy_node_replacement_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetVisibleToAllUsers = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_visible_to_all_users_input) -> [])
      ~input_serializer:(fun (request : set_visible_to_all_users_input) ->
        Json_serializers.set_visible_to_all_users_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.SetVisibleToAllUsers" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_visible_to_all_users_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_visible_to_all_users_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartNotebookExecution = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : start_notebook_execution_input) -> [])
      ~input_serializer:(fun (request : start_notebook_execution_input) ->
        Json_serializers.start_notebook_execution_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.StartNotebookExecution" ~service
      ~output_deserializer:Json_deserializers.start_notebook_execution_output_of_yojson
      ~error_deserializer

  let request context (request : start_notebook_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_notebook_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : start_session_input) -> [])
      ~input_serializer:(fun (request : start_session_input) ->
        Json_serializers.start_session_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.StartSession" ~service
      ~output_deserializer:Json_deserializers.start_session_output_of_yojson ~error_deserializer

  let request context (request : start_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopNotebookExecution = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_notebook_execution_input) -> [])
      ~input_serializer:(fun (request : stop_notebook_execution_input) ->
        Json_serializers.stop_notebook_execution_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.StopNotebookExecution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_notebook_execution_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_notebook_execution_input) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateJobFlows = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : terminate_job_flows_input) -> [])
      ~input_serializer:(fun (request : terminate_job_flows_input) ->
        Json_serializers.terminate_job_flows_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.TerminateJobFlows" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : terminate_job_flows_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_job_flows_input) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateSession = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : terminate_session_input) -> [])
      ~input_serializer:(fun (request : terminate_session_input) ->
        Json_serializers.terminate_session_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.TerminateSession" ~service
      ~output_deserializer:Json_deserializers.terminate_session_output_of_yojson ~error_deserializer

  let request context (request : terminate_session_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_session_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStudio = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.emr#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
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
      ~endpoint_params:(fun (_ : update_studio_input) -> [])
      ~input_serializer:(fun (request : update_studio_input) ->
        Json_serializers.update_studio_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.UpdateStudio" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_studio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_studio_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStudioSessionMapping = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.emr#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.emr#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_studio_session_mapping_input) -> [])
      ~input_serializer:(fun (request : update_studio_session_mapping_input) ->
        Json_serializers.update_studio_session_mapping_input_to_yojson request)
      ~shape_name:"ElasticMapReduce.UpdateStudioSessionMapping" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_studio_session_mapping_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_studio_session_mapping_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_cluster_output (x : describe_cluster_output) =
    Smaws_Lib.Jmespath.Object
      [ ("Cluster", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster v) x.cluster) ]

  and jmespath_of_cluster (x : cluster) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SessionEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.session_enabled
        );
        ( "MonitoringConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_monitoring_configuration v)
            x.monitoring_configuration );
        ( "ExtendedSupport",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.extended_support
        );
        ( "EbsRootVolumeThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.ebs_root_volume_throughput );
        ( "EbsRootVolumeIops",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.ebs_root_volume_iops );
        ( "OSReleaseLabel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.os_release_label );
        ( "PlacementGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_group_config_list v)
            x.placement_groups );
        ( "StepConcurrencyLevel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.step_concurrency_level );
        ( "OutpostArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.outpost_arn );
        ( "ClusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "KerberosAttributes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kerberos_attributes v)
            x.kerberos_attributes );
        ( "RepoUpgradeOnBoot",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_repo_upgrade_on_boot v)
            x.repo_upgrade_on_boot );
        ( "EbsRootVolumeSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.ebs_root_volume_size );
        ( "CustomAmiId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.custom_ami_id
        );
        ( "ScaleDownBehavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_scale_down_behavior v)
            x.scale_down_behavior );
        ( "AutoScalingRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.auto_scaling_role );
        ( "SecurityConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.security_configuration );
        ( "Configurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_configuration_list v)
            x.configurations );
        ( "MasterPublicDnsName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_public_dns_name );
        ( "NormalizedInstanceHours",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.normalized_instance_hours );
        ( "ServiceRole",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_role
        );
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ( "Applications",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_application_list v)
            x.applications );
        ( "VisibleToAllUsers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.visible_to_all_users );
        ( "UnhealthyNodeReplacement",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.unhealthy_node_replacement );
        ( "TerminationProtected",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.termination_protected );
        ( "AutoTerminate",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.auto_terminate
        );
        ( "ReleaseLabel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.release_label
        );
        ( "RunningAmiVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.running_ami_version );
        ( "RequestedAmiVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.requested_ami_version );
        ( "LogEncryptionKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.log_encryption_kms_key_id );
        ( "LogUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.log_uri );
        ( "InstanceCollectionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_collection_type v)
            x.instance_collection_type );
        ( "Ec2InstanceAttributes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ec2_instance_attributes v)
            x.ec2_instance_attributes );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster_status v) x.status );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ("Id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_monitoring_configuration (x : monitoring_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "S3LoggingConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_s3_logging_configuration v)
            x.s3_logging_configuration );
        ( "CloudWatchLogConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cloud_watch_log_configuration v)
            x.cloud_watch_log_configuration );
      ]

  and jmespath_of_s3_logging_configuration (x : s3_logging_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogTypeUploadPolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_map v)
            x.log_type_upload_policy );
      ]

  and jmespath_of_log_type_map (x : log_type_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (jmespath_of_log_type k),
             jmespath_of_log_upload_policy_value v ))
         x)

  and jmespath_of_log_type (x : log_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PERSISTENT_UI_LOGS -> "persistent-ui-logs"
      | APPLICATION_LOGS -> "application-logs"
      | SYSTEM_LOGS -> "system-logs"
      | Unknown_value v -> v)

  and jmespath_of_log_upload_policy_value (x : log_upload_policy_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLED -> "disabled"
      | ON_CUSTOMER_S3ONLY -> "on-customer-s3only"
      | EMR_MANAGED -> "emr-managed"
      | Unknown_value v -> v)

  and jmespath_of_cloud_watch_log_configuration (x : cloud_watch_log_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogTypes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_types_map v) x.log_types );
        ( "EncryptionKeyArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.encryption_key_arn );
        ( "LogStreamNamePrefix",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.log_stream_name_prefix );
        ( "LogGroupName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.log_group_name
        );
        ("Enabled", Smaws_Lib.Jmespath.Bool x.enabled);
      ]

  and jmespath_of_log_types_map (x : log_types_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k),
             jmespath_of_xml_string_list v ))
         x)

  and jmespath_of_xml_string_list (x : xml_string_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_placement_group_config_list (x : placement_group_config_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_placement_group_config v) x)

  and jmespath_of_placement_group_config (x : placement_group_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PlacementStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_group_strategy v)
            x.placement_strategy );
        ("InstanceRole", jmespath_of_instance_role_type x.instance_role);
      ]

  and jmespath_of_placement_group_strategy (x : placement_group_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NONE -> "NONE"
      | CLUSTER -> "CLUSTER"
      | PARTITION -> "PARTITION"
      | SPREAD -> "SPREAD"
      | Unknown_value v -> v)

  and jmespath_of_instance_role_type (x : instance_role_type) =
    Smaws_Lib.Jmespath.String
      (match x with TASK -> "TASK" | CORE -> "CORE" | MASTER -> "MASTER" | Unknown_value v -> v)

  and jmespath_of_kerberos_attributes (x : kerberos_attributes) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ADDomainJoinPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ad_domain_join_password );
        ( "ADDomainJoinUser",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ad_domain_join_user );
        ( "CrossRealmTrustPrincipalPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cross_realm_trust_principal_password );
        ("KdcAdminPassword", Smaws_Lib.Jmespath.String x.kdc_admin_password);
        ("Realm", Smaws_Lib.Jmespath.String x.realm);
      ]

  and jmespath_of_repo_upgrade_on_boot (x : repo_upgrade_on_boot) =
    Smaws_Lib.Jmespath.String
      (match x with NONE -> "NONE" | SECURITY -> "SECURITY" | Unknown_value v -> v)

  and jmespath_of_scale_down_behavior (x : scale_down_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TERMINATE_AT_TASK_COMPLETION -> "TERMINATE_AT_TASK_COMPLETION"
      | TERMINATE_AT_INSTANCE_HOUR -> "TERMINATE_AT_INSTANCE_HOUR"
      | Unknown_value v -> v)

  and jmespath_of_configuration_list (x : configuration_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_configuration v) x)

  and jmespath_of_configuration (x : configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Properties",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_map v) x.properties );
        ( "Configurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_configuration_list v)
            x.configurations );
        ( "Classification",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.classification
        );
      ]

  and jmespath_of_string_map (x : string_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_tag_list (x : tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
      ]

  and jmespath_of_application_list (x : application_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_application v) x)

  and jmespath_of_application (x : application) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AdditionalInfo",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_map v) x.additional_info
        );
        ("Args", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.args);
        ( "Version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_string_list (x : string_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_instance_collection_type (x : instance_collection_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INSTANCE_GROUP -> "INSTANCE_GROUP"
      | INSTANCE_FLEET -> "INSTANCE_FLEET"
      | Unknown_value v -> v)

  and jmespath_of_ec2_instance_attributes (x : ec2_instance_attributes) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AdditionalSlaveSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_string_list v)
            x.additional_slave_security_groups );
        ( "AdditionalMasterSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_string_list v)
            x.additional_master_security_groups );
        ( "ServiceAccessSecurityGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_access_security_group );
        ( "EmrManagedSlaveSecurityGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.emr_managed_slave_security_group );
        ( "EmrManagedMasterSecurityGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.emr_managed_master_security_group );
        ( "IamInstanceProfile",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.iam_instance_profile );
        ( "RequestedEc2AvailabilityZones",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_xml_string_max_len256_list v)
            x.requested_ec2_availability_zones );
        ( "Ec2AvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ec2_availability_zone );
        ( "RequestedEc2SubnetIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_xml_string_max_len256_list v)
            x.requested_ec2_subnet_ids );
        ( "Ec2SubnetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ec2_subnet_id
        );
        ( "Ec2KeyName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ec2_key_name
        );
      ]

  and jmespath_of_xml_string_max_len256_list (x : xml_string_max_len256_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_cluster_status (x : cluster_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ErrorDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_error_detail_list v)
            x.error_details );
        ( "Timeline",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster_timeline v) x.timeline );
        ( "StateChangeReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cluster_state_change_reason v)
            x.state_change_reason );
        ("State", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster_state v) x.state);
      ]

  and jmespath_of_error_detail_list (x : error_detail_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_error_detail v) x)

  and jmespath_of_error_detail (x : error_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ErrorMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.error_message
        );
        ( "ErrorData",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_error_data v) x.error_data );
        ( "ErrorCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.error_code );
      ]

  and jmespath_of_error_data (x : error_data) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_string_map v) x)

  and jmespath_of_cluster_timeline (x : cluster_timeline) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_date_time );
        ( "ReadyDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.ready_date_time );
        ( "CreationDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_date_time );
      ]

  and jmespath_of_cluster_state_change_reason (x : cluster_state_change_reason) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Code",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cluster_state_change_reason_code v)
            x.code );
      ]

  and jmespath_of_cluster_state_change_reason_code (x : cluster_state_change_reason_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ALL_STEPS_COMPLETED -> "ALL_STEPS_COMPLETED"
      | STEP_FAILURE -> "STEP_FAILURE"
      | USER_REQUEST -> "USER_REQUEST"
      | BOOTSTRAP_FAILURE -> "BOOTSTRAP_FAILURE"
      | INSTANCE_FLEET_TIMEOUT -> "INSTANCE_FLEET_TIMEOUT"
      | INSTANCE_FAILURE -> "INSTANCE_FAILURE"
      | VALIDATION_ERROR -> "VALIDATION_ERROR"
      | INTERNAL_ERROR -> "INTERNAL_ERROR"
      | Unknown_value v -> v)

  and jmespath_of_cluster_state (x : cluster_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TERMINATED_WITH_ERRORS -> "TERMINATED_WITH_ERRORS"
      | TERMINATED -> "TERMINATED"
      | TERMINATING -> "TERMINATING"
      | WAITING -> "WAITING"
      | RUNNING -> "RUNNING"
      | BOOTSTRAPPING -> "BOOTSTRAPPING"
      | STARTING -> "STARTING"
      | Unknown_value v -> v)

  and jmespath_of_describe_step_output (x : describe_step_output) =
    Smaws_Lib.Jmespath.Object
      [ ("Step", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step v) x.step) ]

  and jmespath_of_step (x : step) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EncryptionKeyArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.encryption_key_arn );
        ( "LogUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.log_uri );
        ( "ExecutionRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_role_arn );
        ("Status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step_status v) x.status);
        ( "ActionOnFailure",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_action_on_failure v)
            x.action_on_failure );
        ( "Config",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_hadoop_step_config v) x.config );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ("Id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_step_status (x : step_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Timeline",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step_timeline v) x.timeline );
        ( "FailureDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_failure_details v)
            x.failure_details );
        ( "StateChangeReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_step_state_change_reason v)
            x.state_change_reason );
        ("State", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_step_state v) x.state);
      ]

  and jmespath_of_step_timeline (x : step_timeline) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_date_time );
        ( "StartDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_date_time );
        ( "CreationDateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_date_time );
      ]

  and jmespath_of_failure_details (x : failure_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogFile",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.log_file );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
      ]

  and jmespath_of_step_state_change_reason (x : step_state_change_reason) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Code",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_step_state_change_reason_code v)
            x.code );
      ]

  and jmespath_of_step_state_change_reason_code (x : step_state_change_reason_code) =
    Smaws_Lib.Jmespath.String (match x with NONE -> "NONE" | Unknown_value v -> v)

  and jmespath_of_step_state (x : step_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INTERRUPTED -> "INTERRUPTED"
      | FAILED -> "FAILED"
      | CANCELLED -> "CANCELLED"
      | COMPLETED -> "COMPLETED"
      | RUNNING -> "RUNNING"
      | CANCEL_PENDING -> "CANCEL_PENDING"
      | PENDING -> "PENDING"
      | Unknown_value v -> v)

  and jmespath_of_action_on_failure (x : action_on_failure) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONTINUE -> "CONTINUE"
      | CANCEL_AND_WAIT -> "CANCEL_AND_WAIT"
      | TERMINATE_CLUSTER -> "TERMINATE_CLUSTER"
      | TERMINATE_JOB_FLOW -> "TERMINATE_JOB_FLOW"
      | Unknown_value v -> v)

  and jmespath_of_hadoop_step_config (x : hadoop_step_config) =
    Smaws_Lib.Jmespath.Object
      [
        ("Args", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.args);
        ( "MainClass",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.main_class );
        ( "Properties",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_map v) x.properties );
        ("Jar", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.jar);
      ]

  let cluster_running =
    {
      Smaws_Lib.Waiter.name = "ClusterRunning";
      operation = DescribeCluster.operation;
      to_jmespath = jmespath_of_describe_cluster_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "RUNNING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "WAITING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "TERMINATING";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "TERMINATED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "TERMINATED_WITH_ERRORS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_cluster_running context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait cluster_running input

  let cluster_terminated =
    {
      Smaws_Lib.Waiter.name = "ClusterTerminated";
      operation = DescribeCluster.operation;
      to_jmespath = jmespath_of_describe_cluster_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "TERMINATED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Cluster.Status.State";
                  expected = "TERMINATED_WITH_ERRORS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_cluster_terminated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait cluster_terminated input

  let step_complete =
    {
      Smaws_Lib.Waiter.name = "StepComplete";
      operation = DescribeStep.operation;
      to_jmespath = jmespath_of_describe_step_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Step.Status.State";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Step.Status.State";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Step.Status.State";
                  expected = "CANCELLED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_step_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait step_complete input
end
