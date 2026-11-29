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
