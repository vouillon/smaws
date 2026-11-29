open Types
open Service_metadata

module AddAssociation = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_association_request) -> [])
      ~input_serializer:(fun (request : add_association_request) ->
        Json_serializers.add_association_request_to_yojson request)
      ~shape_name:"SageMaker.AddAssociation" ~service
      ~output_deserializer:Json_deserializers.add_association_response_of_yojson ~error_deserializer

  let request context (request : add_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddTags = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_input) -> [])
      ~input_serializer:(fun (request : add_tags_input) ->
        Json_serializers.add_tags_input_to_yojson request)
      ~shape_name:"SageMaker.AddTags" ~service
      ~output_deserializer:Json_deserializers.add_tags_output_of_yojson ~error_deserializer

  let request context (request : add_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateTrialComponent = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_trial_component_request) -> [])
      ~input_serializer:(fun (request : associate_trial_component_request) ->
        Json_serializers.associate_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.AssociateTrialComponent" ~service
      ~output_deserializer:Json_deserializers.associate_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : associate_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachClusterNodeVolume = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_cluster_node_volume_request) -> [])
      ~input_serializer:(fun (request : attach_cluster_node_volume_request) ->
        Json_serializers.attach_cluster_node_volume_request_to_yojson request)
      ~shape_name:"SageMaker.AttachClusterNodeVolume" ~service
      ~output_deserializer:Json_deserializers.attach_cluster_node_volume_response_of_yojson
      ~error_deserializer

  let request context (request : attach_cluster_node_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_cluster_node_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchAddClusterNodes = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_add_cluster_nodes_request) -> [])
      ~input_serializer:(fun (request : batch_add_cluster_nodes_request) ->
        Json_serializers.batch_add_cluster_nodes_request_to_yojson request)
      ~shape_name:"SageMaker.BatchAddClusterNodes" ~service
      ~output_deserializer:Json_deserializers.batch_add_cluster_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : batch_add_cluster_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_add_cluster_nodes_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteClusterNodes = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_cluster_nodes_request) -> [])
      ~input_serializer:(fun (request : batch_delete_cluster_nodes_request) ->
        Json_serializers.batch_delete_cluster_nodes_request_to_yojson request)
      ~shape_name:"SageMaker.BatchDeleteClusterNodes" ~service
      ~output_deserializer:Json_deserializers.batch_delete_cluster_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_cluster_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_cluster_nodes_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDescribeModelPackage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_describe_model_package_input) -> [])
      ~input_serializer:(fun (request : batch_describe_model_package_input) ->
        Json_serializers.batch_describe_model_package_input_to_yojson request)
      ~shape_name:"SageMaker.BatchDescribeModelPackage" ~service
      ~output_deserializer:Json_deserializers.batch_describe_model_package_output_of_yojson
      ~error_deserializer

  let request context (request : batch_describe_model_package_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_describe_model_package_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchRebootClusterNodes = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_reboot_cluster_nodes_request) -> [])
      ~input_serializer:(fun (request : batch_reboot_cluster_nodes_request) ->
        Json_serializers.batch_reboot_cluster_nodes_request_to_yojson request)
      ~shape_name:"SageMaker.BatchRebootClusterNodes" ~service
      ~output_deserializer:Json_deserializers.batch_reboot_cluster_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : batch_reboot_cluster_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_reboot_cluster_nodes_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchReplaceClusterNodes = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_replace_cluster_nodes_request) -> [])
      ~input_serializer:(fun (request : batch_replace_cluster_nodes_request) ->
        Json_serializers.batch_replace_cluster_nodes_request_to_yojson request)
      ~shape_name:"SageMaker.BatchReplaceClusterNodes" ~service
      ~output_deserializer:Json_deserializers.batch_replace_cluster_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : batch_replace_cluster_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_replace_cluster_nodes_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAction = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_action_request) -> [])
      ~input_serializer:(fun (request : create_action_request) ->
        Json_serializers.create_action_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAction" ~service
      ~output_deserializer:Json_deserializers.create_action_response_of_yojson ~error_deserializer

  let request context (request : create_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAIBenchmarkJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ai_benchmark_job_request) -> [])
      ~input_serializer:(fun (request : create_ai_benchmark_job_request) ->
        Json_serializers.create_ai_benchmark_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAIBenchmarkJob" ~service
      ~output_deserializer:Json_deserializers.create_ai_benchmark_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_ai_benchmark_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ai_benchmark_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAIRecommendationJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ai_recommendation_job_request) -> [])
      ~input_serializer:(fun (request : create_ai_recommendation_job_request) ->
        Json_serializers.create_ai_recommendation_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAIRecommendationJob" ~service
      ~output_deserializer:Json_deserializers.create_ai_recommendation_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_ai_recommendation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ai_recommendation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAIWorkloadConfig = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ai_workload_config_request) -> [])
      ~input_serializer:(fun (request : create_ai_workload_config_request) ->
        Json_serializers.create_ai_workload_config_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAIWorkloadConfig" ~service
      ~output_deserializer:Json_deserializers.create_ai_workload_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_ai_workload_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ai_workload_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlgorithm = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_algorithm_input) -> [])
      ~input_serializer:(fun (request : create_algorithm_input) ->
        Json_serializers.create_algorithm_input_to_yojson request)
      ~shape_name:"SageMaker.CreateAlgorithm" ~service
      ~output_deserializer:Json_deserializers.create_algorithm_output_of_yojson ~error_deserializer

  let request context (request : create_algorithm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_algorithm_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApp = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_app_request) -> [])
      ~input_serializer:(fun (request : create_app_request) ->
        Json_serializers.create_app_request_to_yojson request)
      ~shape_name:"SageMaker.CreateApp" ~service
      ~output_deserializer:Json_deserializers.create_app_response_of_yojson ~error_deserializer

  let request context (request : create_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAppImageConfig = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_app_image_config_request) -> [])
      ~input_serializer:(fun (request : create_app_image_config_request) ->
        Json_serializers.create_app_image_config_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAppImageConfig" ~service
      ~output_deserializer:Json_deserializers.create_app_image_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_app_image_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_app_image_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateArtifact = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_artifact_request) -> [])
      ~input_serializer:(fun (request : create_artifact_request) ->
        Json_serializers.create_artifact_request_to_yojson request)
      ~shape_name:"SageMaker.CreateArtifact" ~service
      ~output_deserializer:Json_deserializers.create_artifact_response_of_yojson ~error_deserializer

  let request context (request : create_artifact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_artifact_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutoMLJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_auto_ml_job_request) -> [])
      ~input_serializer:(fun (request : create_auto_ml_job_request) ->
        Json_serializers.create_auto_ml_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAutoMLJob" ~service
      ~output_deserializer:Json_deserializers.create_auto_ml_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_auto_ml_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_auto_ml_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutoMLJobV2 = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_auto_ml_job_v2_request) -> [])
      ~input_serializer:(fun (request : create_auto_ml_job_v2_request) ->
        Json_serializers.create_auto_ml_job_v2_request_to_yojson request)
      ~shape_name:"SageMaker.CreateAutoMLJobV2" ~service
      ~output_deserializer:Json_deserializers.create_auto_ml_job_v2_response_of_yojson
      ~error_deserializer

  let request context (request : create_auto_ml_job_v2_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_auto_ml_job_v2_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCluster = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_request) -> [])
      ~input_serializer:(fun (request : create_cluster_request) ->
        Json_serializers.create_cluster_request_to_yojson request)
      ~shape_name:"SageMaker.CreateCluster" ~service
      ~output_deserializer:Json_deserializers.create_cluster_response_of_yojson ~error_deserializer

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateClusterSchedulerConfig = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_scheduler_config_request) -> [])
      ~input_serializer:(fun (request : create_cluster_scheduler_config_request) ->
        Json_serializers.create_cluster_scheduler_config_request_to_yojson request)
      ~shape_name:"SageMaker.CreateClusterSchedulerConfig" ~service
      ~output_deserializer:Json_deserializers.create_cluster_scheduler_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCodeRepository = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_code_repository_input) -> [])
      ~input_serializer:(fun (request : create_code_repository_input) ->
        Json_serializers.create_code_repository_input_to_yojson request)
      ~shape_name:"SageMaker.CreateCodeRepository" ~service
      ~output_deserializer:Json_deserializers.create_code_repository_output_of_yojson
      ~error_deserializer

  let request context (request : create_code_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_code_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCompilationJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_compilation_job_request) -> [])
      ~input_serializer:(fun (request : create_compilation_job_request) ->
        Json_serializers.create_compilation_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateCompilationJob" ~service
      ~output_deserializer:Json_deserializers.create_compilation_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_compilation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_compilation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateComputeQuota = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_compute_quota_request) -> [])
      ~input_serializer:(fun (request : create_compute_quota_request) ->
        Json_serializers.create_compute_quota_request_to_yojson request)
      ~shape_name:"SageMaker.CreateComputeQuota" ~service
      ~output_deserializer:Json_deserializers.create_compute_quota_response_of_yojson
      ~error_deserializer

  let request context (request : create_compute_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_compute_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContext = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_context_request) -> [])
      ~input_serializer:(fun (request : create_context_request) ->
        Json_serializers.create_context_request_to_yojson request)
      ~shape_name:"SageMaker.CreateContext" ~service
      ~output_deserializer:Json_deserializers.create_context_response_of_yojson ~error_deserializer

  let request context (request : create_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : create_data_quality_job_definition_request) ->
        Json_serializers.create_data_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.CreateDataQualityJobDefinition" ~service
      ~output_deserializer:Json_deserializers.create_data_quality_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDeviceFleet = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_device_fleet_request) -> [])
      ~input_serializer:(fun (request : create_device_fleet_request) ->
        Json_serializers.create_device_fleet_request_to_yojson request)
      ~shape_name:"SageMaker.CreateDeviceFleet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_device_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_device_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDomain = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_domain_request) -> [])
      ~input_serializer:(fun (request : create_domain_request) ->
        Json_serializers.create_domain_request_to_yojson request)
      ~shape_name:"SageMaker.CreateDomain" ~service
      ~output_deserializer:Json_deserializers.create_domain_response_of_yojson ~error_deserializer

  let request context (request : create_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEdgeDeploymentPlan = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_edge_deployment_plan_request) -> [])
      ~input_serializer:(fun (request : create_edge_deployment_plan_request) ->
        Json_serializers.create_edge_deployment_plan_request_to_yojson request)
      ~shape_name:"SageMaker.CreateEdgeDeploymentPlan" ~service
      ~output_deserializer:Json_deserializers.create_edge_deployment_plan_response_of_yojson
      ~error_deserializer

  let request context (request : create_edge_deployment_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_edge_deployment_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEdgeDeploymentStage = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_edge_deployment_stage_request) -> [])
      ~input_serializer:(fun (request : create_edge_deployment_stage_request) ->
        Json_serializers.create_edge_deployment_stage_request_to_yojson request)
      ~shape_name:"SageMaker.CreateEdgeDeploymentStage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_edge_deployment_stage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_edge_deployment_stage_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEdgePackagingJob = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_edge_packaging_job_request) -> [])
      ~input_serializer:(fun (request : create_edge_packaging_job_request) ->
        Json_serializers.create_edge_packaging_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateEdgePackagingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_edge_packaging_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_edge_packaging_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpoint = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_input) -> [])
      ~input_serializer:(fun (request : create_endpoint_input) ->
        Json_serializers.create_endpoint_input_to_yojson request)
      ~shape_name:"SageMaker.CreateEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_output_of_yojson ~error_deserializer

  let request context (request : create_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpointConfig = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_config_input) -> [])
      ~input_serializer:(fun (request : create_endpoint_config_input) ->
        Json_serializers.create_endpoint_config_input_to_yojson request)
      ~shape_name:"SageMaker.CreateEndpointConfig" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_config_output_of_yojson
      ~error_deserializer

  let request context (request : create_endpoint_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExperiment = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_experiment_request) -> [])
      ~input_serializer:(fun (request : create_experiment_request) ->
        Json_serializers.create_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.CreateExperiment" ~service
      ~output_deserializer:Json_deserializers.create_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : create_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFeatureGroup = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_feature_group_request) -> [])
      ~input_serializer:(fun (request : create_feature_group_request) ->
        Json_serializers.create_feature_group_request_to_yojson request)
      ~shape_name:"SageMaker.CreateFeatureGroup" ~service
      ~output_deserializer:Json_deserializers.create_feature_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_feature_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_feature_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFlowDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_flow_definition_request) -> [])
      ~input_serializer:(fun (request : create_flow_definition_request) ->
        Json_serializers.create_flow_definition_request_to_yojson request)
      ~shape_name:"SageMaker.CreateFlowDefinition" ~service
      ~output_deserializer:Json_deserializers.create_flow_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_flow_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_flow_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHub = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hub_request) -> [])
      ~input_serializer:(fun (request : create_hub_request) ->
        Json_serializers.create_hub_request_to_yojson request)
      ~shape_name:"SageMaker.CreateHub" ~service
      ~output_deserializer:Json_deserializers.create_hub_response_of_yojson ~error_deserializer

  let request context (request : create_hub_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hub_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHubContentPresignedUrls = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hub_content_presigned_urls_request) -> [])
      ~input_serializer:(fun (request : create_hub_content_presigned_urls_request) ->
        Json_serializers.create_hub_content_presigned_urls_request_to_yojson request)
      ~shape_name:"SageMaker.CreateHubContentPresignedUrls" ~service
      ~output_deserializer:Json_deserializers.create_hub_content_presigned_urls_response_of_yojson
      ~error_deserializer

  let request context (request : create_hub_content_presigned_urls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hub_content_presigned_urls_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHubContentReference = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hub_content_reference_request) -> [])
      ~input_serializer:(fun (request : create_hub_content_reference_request) ->
        Json_serializers.create_hub_content_reference_request_to_yojson request)
      ~shape_name:"SageMaker.CreateHubContentReference" ~service
      ~output_deserializer:Json_deserializers.create_hub_content_reference_response_of_yojson
      ~error_deserializer

  let request context (request : create_hub_content_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hub_content_reference_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHumanTaskUi = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_human_task_ui_request) -> [])
      ~input_serializer:(fun (request : create_human_task_ui_request) ->
        Json_serializers.create_human_task_ui_request_to_yojson request)
      ~shape_name:"SageMaker.CreateHumanTaskUi" ~service
      ~output_deserializer:Json_deserializers.create_human_task_ui_response_of_yojson
      ~error_deserializer

  let request context (request : create_human_task_ui_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_human_task_ui_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHyperParameterTuningJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hyper_parameter_tuning_job_request) -> [])
      ~input_serializer:(fun (request : create_hyper_parameter_tuning_job_request) ->
        Json_serializers.create_hyper_parameter_tuning_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateHyperParameterTuningJob" ~service
      ~output_deserializer:Json_deserializers.create_hyper_parameter_tuning_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImage = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_image_request) -> [])
      ~input_serializer:(fun (request : create_image_request) ->
        Json_serializers.create_image_request_to_yojson request)
      ~shape_name:"SageMaker.CreateImage" ~service
      ~output_deserializer:Json_deserializers.create_image_response_of_yojson ~error_deserializer

  let request context (request : create_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImageVersion = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_image_version_request) -> [])
      ~input_serializer:(fun (request : create_image_version_request) ->
        Json_serializers.create_image_version_request_to_yojson request)
      ~shape_name:"SageMaker.CreateImageVersion" ~service
      ~output_deserializer:Json_deserializers.create_image_version_response_of_yojson
      ~error_deserializer

  let request context (request : create_image_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_image_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInferenceComponent = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_inference_component_input) -> [])
      ~input_serializer:(fun (request : create_inference_component_input) ->
        Json_serializers.create_inference_component_input_to_yojson request)
      ~shape_name:"SageMaker.CreateInferenceComponent" ~service
      ~output_deserializer:Json_deserializers.create_inference_component_output_of_yojson
      ~error_deserializer

  let request context (request : create_inference_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_inference_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInferenceExperiment = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : create_inference_experiment_request) ->
        Json_serializers.create_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.CreateInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.create_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : create_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInferenceRecommendationsJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_inference_recommendations_job_request) -> [])
      ~input_serializer:(fun (request : create_inference_recommendations_job_request) ->
        Json_serializers.create_inference_recommendations_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateInferenceRecommendationsJob" ~service
      ~output_deserializer:
        Json_deserializers.create_inference_recommendations_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_inference_recommendations_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_inference_recommendations_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_job_request) -> [])
      ~input_serializer:(fun (request : create_job_request) ->
        Json_serializers.create_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateJob" ~service
      ~output_deserializer:Json_deserializers.create_job_response_of_yojson ~error_deserializer

  let request context (request : create_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLabelingJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_labeling_job_request) -> [])
      ~input_serializer:(fun (request : create_labeling_job_request) ->
        Json_serializers.create_labeling_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateLabelingJob" ~service
      ~output_deserializer:Json_deserializers.create_labeling_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_labeling_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_labeling_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMlflowApp = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_mlflow_app_request) -> [])
      ~input_serializer:(fun (request : create_mlflow_app_request) ->
        Json_serializers.create_mlflow_app_request_to_yojson request)
      ~shape_name:"SageMaker.CreateMlflowApp" ~service
      ~output_deserializer:Json_deserializers.create_mlflow_app_response_of_yojson
      ~error_deserializer

  let request context (request : create_mlflow_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_mlflow_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMlflowTrackingServer = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : create_mlflow_tracking_server_request) ->
        Json_serializers.create_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.CreateMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.create_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : create_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModel = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_input) -> [])
      ~input_serializer:(fun (request : create_model_input) ->
        Json_serializers.create_model_input_to_yojson request)
      ~shape_name:"SageMaker.CreateModel" ~service
      ~output_deserializer:Json_deserializers.create_model_output_of_yojson ~error_deserializer

  let request context (request : create_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelBiasJobDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_bias_job_definition_request) -> [])
      ~input_serializer:(fun (request : create_model_bias_job_definition_request) ->
        Json_serializers.create_model_bias_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.CreateModelBiasJobDefinition" ~service
      ~output_deserializer:Json_deserializers.create_model_bias_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_bias_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_bias_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelCard = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_card_request) -> [])
      ~input_serializer:(fun (request : create_model_card_request) ->
        Json_serializers.create_model_card_request_to_yojson request)
      ~shape_name:"SageMaker.CreateModelCard" ~service
      ~output_deserializer:Json_deserializers.create_model_card_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_card_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_card_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelCardExportJob = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_card_export_job_request) -> [])
      ~input_serializer:(fun (request : create_model_card_export_job_request) ->
        Json_serializers.create_model_card_export_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateModelCardExportJob" ~service
      ~output_deserializer:Json_deserializers.create_model_card_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_card_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_card_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelExplainabilityJobDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_explainability_job_definition_request) -> [])
      ~input_serializer:(fun (request : create_model_explainability_job_definition_request) ->
        Json_serializers.create_model_explainability_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.CreateModelExplainabilityJobDefinition" ~service
      ~output_deserializer:
        Json_deserializers.create_model_explainability_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_explainability_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_explainability_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelPackage = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_package_input) -> [])
      ~input_serializer:(fun (request : create_model_package_input) ->
        Json_serializers.create_model_package_input_to_yojson request)
      ~shape_name:"SageMaker.CreateModelPackage" ~service
      ~output_deserializer:Json_deserializers.create_model_package_output_of_yojson
      ~error_deserializer

  let request context (request : create_model_package_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_package_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelPackageGroup = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_package_group_input) -> [])
      ~input_serializer:(fun (request : create_model_package_group_input) ->
        Json_serializers.create_model_package_group_input_to_yojson request)
      ~shape_name:"SageMaker.CreateModelPackageGroup" ~service
      ~output_deserializer:Json_deserializers.create_model_package_group_output_of_yojson
      ~error_deserializer

  let request context (request : create_model_package_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_package_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_model_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : create_model_quality_job_definition_request) ->
        Json_serializers.create_model_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.CreateModelQualityJobDefinition" ~service
      ~output_deserializer:Json_deserializers.create_model_quality_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : create_monitoring_schedule_request) ->
        Json_serializers.create_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.CreateMonitoringSchedule" ~service
      ~output_deserializer:Json_deserializers.create_monitoring_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : create_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNotebookInstance = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : create_notebook_instance_input) ->
        Json_serializers.create_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.CreateNotebookInstance" ~service
      ~output_deserializer:Json_deserializers.create_notebook_instance_output_of_yojson
      ~error_deserializer

  let request context (request : create_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNotebookInstanceLifecycleConfig = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_notebook_instance_lifecycle_config_input) -> [])
      ~input_serializer:(fun (request : create_notebook_instance_lifecycle_config_input) ->
        Json_serializers.create_notebook_instance_lifecycle_config_input_to_yojson request)
      ~shape_name:"SageMaker.CreateNotebookInstanceLifecycleConfig" ~service
      ~output_deserializer:
        Json_deserializers.create_notebook_instance_lifecycle_config_output_of_yojson
      ~error_deserializer

  let request context (request : create_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOptimizationJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_optimization_job_request) -> [])
      ~input_serializer:(fun (request : create_optimization_job_request) ->
        Json_serializers.create_optimization_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateOptimizationJob" ~service
      ~output_deserializer:Json_deserializers.create_optimization_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_optimization_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_optimization_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartnerApp = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_partner_app_request) -> [])
      ~input_serializer:(fun (request : create_partner_app_request) ->
        Json_serializers.create_partner_app_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePartnerApp" ~service
      ~output_deserializer:Json_deserializers.create_partner_app_response_of_yojson
      ~error_deserializer

  let request context (request : create_partner_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partner_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartnerAppPresignedUrl = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_partner_app_presigned_url_request) -> [])
      ~input_serializer:(fun (request : create_partner_app_presigned_url_request) ->
        Json_serializers.create_partner_app_presigned_url_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePartnerAppPresignedUrl" ~service
      ~output_deserializer:Json_deserializers.create_partner_app_presigned_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_partner_app_presigned_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partner_app_presigned_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePipeline = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_pipeline_request) -> [])
      ~input_serializer:(fun (request : create_pipeline_request) ->
        Json_serializers.create_pipeline_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePipeline" ~service
      ~output_deserializer:Json_deserializers.create_pipeline_response_of_yojson ~error_deserializer

  let request context (request : create_pipeline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_pipeline_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePresignedDomainUrl = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_presigned_domain_url_request) -> [])
      ~input_serializer:(fun (request : create_presigned_domain_url_request) ->
        Json_serializers.create_presigned_domain_url_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePresignedDomainUrl" ~service
      ~output_deserializer:Json_deserializers.create_presigned_domain_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_presigned_domain_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_presigned_domain_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePresignedMlflowAppUrl = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_presigned_mlflow_app_url_request) -> [])
      ~input_serializer:(fun (request : create_presigned_mlflow_app_url_request) ->
        Json_serializers.create_presigned_mlflow_app_url_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePresignedMlflowAppUrl" ~service
      ~output_deserializer:Json_deserializers.create_presigned_mlflow_app_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_presigned_mlflow_app_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_presigned_mlflow_app_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePresignedMlflowTrackingServerUrl = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_presigned_mlflow_tracking_server_url_request) -> [])
      ~input_serializer:(fun (request : create_presigned_mlflow_tracking_server_url_request) ->
        Json_serializers.create_presigned_mlflow_tracking_server_url_request_to_yojson request)
      ~shape_name:"SageMaker.CreatePresignedMlflowTrackingServerUrl" ~service
      ~output_deserializer:
        Json_deserializers.create_presigned_mlflow_tracking_server_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_presigned_mlflow_tracking_server_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_presigned_mlflow_tracking_server_url_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreatePresignedNotebookInstanceUrl = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_presigned_notebook_instance_url_input) -> [])
      ~input_serializer:(fun (request : create_presigned_notebook_instance_url_input) ->
        Json_serializers.create_presigned_notebook_instance_url_input_to_yojson request)
      ~shape_name:"SageMaker.CreatePresignedNotebookInstanceUrl" ~service
      ~output_deserializer:
        Json_deserializers.create_presigned_notebook_instance_url_output_of_yojson
      ~error_deserializer

  let request context (request : create_presigned_notebook_instance_url_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_presigned_notebook_instance_url_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProcessingJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_processing_job_request) -> [])
      ~input_serializer:(fun (request : create_processing_job_request) ->
        Json_serializers.create_processing_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateProcessingJob" ~service
      ~output_deserializer:Json_deserializers.create_processing_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_processing_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_processing_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProject = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_project_input) -> [])
      ~input_serializer:(fun (request : create_project_input) ->
        Json_serializers.create_project_input_to_yojson request)
      ~shape_name:"SageMaker.CreateProject" ~service
      ~output_deserializer:Json_deserializers.create_project_output_of_yojson ~error_deserializer

  let request context (request : create_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSpace = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_space_request) -> [])
      ~input_serializer:(fun (request : create_space_request) ->
        Json_serializers.create_space_request_to_yojson request)
      ~shape_name:"SageMaker.CreateSpace" ~service
      ~output_deserializer:Json_deserializers.create_space_response_of_yojson ~error_deserializer

  let request context (request : create_space_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_space_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStudioLifecycleConfig = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_studio_lifecycle_config_request) -> [])
      ~input_serializer:(fun (request : create_studio_lifecycle_config_request) ->
        Json_serializers.create_studio_lifecycle_config_request_to_yojson request)
      ~shape_name:"SageMaker.CreateStudioLifecycleConfig" ~service
      ~output_deserializer:Json_deserializers.create_studio_lifecycle_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrainingJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_training_job_request) -> [])
      ~input_serializer:(fun (request : create_training_job_request) ->
        Json_serializers.create_training_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateTrainingJob" ~service
      ~output_deserializer:Json_deserializers.create_training_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_training_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_training_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrainingPlan = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_training_plan_request) -> [])
      ~input_serializer:(fun (request : create_training_plan_request) ->
        Json_serializers.create_training_plan_request_to_yojson request)
      ~shape_name:"SageMaker.CreateTrainingPlan" ~service
      ~output_deserializer:Json_deserializers.create_training_plan_response_of_yojson
      ~error_deserializer

  let request context (request : create_training_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_training_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransformJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_transform_job_request) -> [])
      ~input_serializer:(fun (request : create_transform_job_request) ->
        Json_serializers.create_transform_job_request_to_yojson request)
      ~shape_name:"SageMaker.CreateTransformJob" ~service
      ~output_deserializer:Json_deserializers.create_transform_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_transform_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transform_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrial = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trial_request) -> [])
      ~input_serializer:(fun (request : create_trial_request) ->
        Json_serializers.create_trial_request_to_yojson request)
      ~shape_name:"SageMaker.CreateTrial" ~service
      ~output_deserializer:Json_deserializers.create_trial_response_of_yojson ~error_deserializer

  let request context (request : create_trial_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trial_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrialComponent = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trial_component_request) -> [])
      ~input_serializer:(fun (request : create_trial_component_request) ->
        Json_serializers.create_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.CreateTrialComponent" ~service
      ~output_deserializer:Json_deserializers.create_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : create_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserProfile = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_profile_request) -> [])
      ~input_serializer:(fun (request : create_user_profile_request) ->
        Json_serializers.create_user_profile_request_to_yojson request)
      ~shape_name:"SageMaker.CreateUserProfile" ~service
      ~output_deserializer:Json_deserializers.create_user_profile_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkforce = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workforce_request) -> [])
      ~input_serializer:(fun (request : create_workforce_request) ->
        Json_serializers.create_workforce_request_to_yojson request)
      ~shape_name:"SageMaker.CreateWorkforce" ~service
      ~output_deserializer:Json_deserializers.create_workforce_response_of_yojson
      ~error_deserializer

  let request context (request : create_workforce_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workforce_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkteam = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workteam_request) -> [])
      ~input_serializer:(fun (request : create_workteam_request) ->
        Json_serializers.create_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.CreateWorkteam" ~service
      ~output_deserializer:Json_deserializers.create_workteam_response_of_yojson ~error_deserializer

  let request context (request : create_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAction = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_action_request) -> [])
      ~input_serializer:(fun (request : delete_action_request) ->
        Json_serializers.delete_action_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAction" ~service
      ~output_deserializer:Json_deserializers.delete_action_response_of_yojson ~error_deserializer

  let request context (request : delete_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAIBenchmarkJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ai_benchmark_job_request) -> [])
      ~input_serializer:(fun (request : delete_ai_benchmark_job_request) ->
        Json_serializers.delete_ai_benchmark_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAIBenchmarkJob" ~service
      ~output_deserializer:Json_deserializers.delete_ai_benchmark_job_response_of_yojson
      ~error_deserializer

  let request context (request : delete_ai_benchmark_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ai_benchmark_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAIRecommendationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ai_recommendation_job_request) -> [])
      ~input_serializer:(fun (request : delete_ai_recommendation_job_request) ->
        Json_serializers.delete_ai_recommendation_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAIRecommendationJob" ~service
      ~output_deserializer:Json_deserializers.delete_ai_recommendation_job_response_of_yojson
      ~error_deserializer

  let request context (request : delete_ai_recommendation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ai_recommendation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAIWorkloadConfig = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ai_workload_config_request) -> [])
      ~input_serializer:(fun (request : delete_ai_workload_config_request) ->
        Json_serializers.delete_ai_workload_config_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAIWorkloadConfig" ~service
      ~output_deserializer:Json_deserializers.delete_ai_workload_config_response_of_yojson
      ~error_deserializer

  let request context (request : delete_ai_workload_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ai_workload_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlgorithm = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_algorithm_input) -> [])
      ~input_serializer:(fun (request : delete_algorithm_input) ->
        Json_serializers.delete_algorithm_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteAlgorithm" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_algorithm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_algorithm_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApp = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_app_request) -> [])
      ~input_serializer:(fun (request : delete_app_request) ->
        Json_serializers.delete_app_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteApp" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAppImageConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_app_image_config_request) -> [])
      ~input_serializer:(fun (request : delete_app_image_config_request) ->
        Json_serializers.delete_app_image_config_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAppImageConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_app_image_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_app_image_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteArtifact = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_artifact_request) -> [])
      ~input_serializer:(fun (request : delete_artifact_request) ->
        Json_serializers.delete_artifact_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteArtifact" ~service
      ~output_deserializer:Json_deserializers.delete_artifact_response_of_yojson ~error_deserializer

  let request context (request : delete_artifact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_artifact_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssociation = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_association_request) -> [])
      ~input_serializer:(fun (request : delete_association_request) ->
        Json_serializers.delete_association_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteAssociation" ~service
      ~output_deserializer:Json_deserializers.delete_association_response_of_yojson
      ~error_deserializer

  let request context (request : delete_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCluster = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cluster_request) -> [])
      ~input_serializer:(fun (request : delete_cluster_request) ->
        Json_serializers.delete_cluster_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteCluster" ~service
      ~output_deserializer:Json_deserializers.delete_cluster_response_of_yojson ~error_deserializer

  let request context (request : delete_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteClusterSchedulerConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cluster_scheduler_config_request) -> [])
      ~input_serializer:(fun (request : delete_cluster_scheduler_config_request) ->
        Json_serializers.delete_cluster_scheduler_config_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteClusterSchedulerConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCodeRepository = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_code_repository_input) -> [])
      ~input_serializer:(fun (request : delete_code_repository_input) ->
        Json_serializers.delete_code_repository_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteCodeRepository" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_code_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_code_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCompilationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_compilation_job_request) -> [])
      ~input_serializer:(fun (request : delete_compilation_job_request) ->
        Json_serializers.delete_compilation_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteCompilationJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_compilation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_compilation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteComputeQuota = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_compute_quota_request) -> [])
      ~input_serializer:(fun (request : delete_compute_quota_request) ->
        Json_serializers.delete_compute_quota_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteComputeQuota" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_compute_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_compute_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContext = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_context_request) -> [])
      ~input_serializer:(fun (request : delete_context_request) ->
        Json_serializers.delete_context_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteContext" ~service
      ~output_deserializer:Json_deserializers.delete_context_response_of_yojson ~error_deserializer

  let request context (request : delete_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : delete_data_quality_job_definition_request) ->
        Json_serializers.delete_data_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteDataQualityJobDefinition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_data_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeviceFleet = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_device_fleet_request) -> [])
      ~input_serializer:(fun (request : delete_device_fleet_request) ->
        Json_serializers.delete_device_fleet_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteDeviceFleet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_device_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_device_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDomain = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_domain_request) -> [])
      ~input_serializer:(fun (request : delete_domain_request) ->
        Json_serializers.delete_domain_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteDomain" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEdgeDeploymentPlan = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_edge_deployment_plan_request) -> [])
      ~input_serializer:(fun (request : delete_edge_deployment_plan_request) ->
        Json_serializers.delete_edge_deployment_plan_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteEdgeDeploymentPlan" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_edge_deployment_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_edge_deployment_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEdgeDeploymentStage = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_edge_deployment_stage_request) -> [])
      ~input_serializer:(fun (request : delete_edge_deployment_stage_request) ->
        Json_serializers.delete_edge_deployment_stage_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteEdgeDeploymentStage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_edge_deployment_stage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_edge_deployment_stage_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_input) -> [])
      ~input_serializer:(fun (request : delete_endpoint_input) ->
        Json_serializers.delete_endpoint_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteEndpoint" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpointConfig = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_config_input) -> [])
      ~input_serializer:(fun (request : delete_endpoint_config_input) ->
        Json_serializers.delete_endpoint_config_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteEndpointConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_endpoint_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExperiment = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_experiment_request) -> [])
      ~input_serializer:(fun (request : delete_experiment_request) ->
        Json_serializers.delete_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteExperiment" ~service
      ~output_deserializer:Json_deserializers.delete_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFeatureGroup = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_feature_group_request) -> [])
      ~input_serializer:(fun (request : delete_feature_group_request) ->
        Json_serializers.delete_feature_group_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteFeatureGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_feature_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_feature_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFlowDefinition = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_flow_definition_request) -> [])
      ~input_serializer:(fun (request : delete_flow_definition_request) ->
        Json_serializers.delete_flow_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteFlowDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_flow_definition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_flow_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_flow_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHub = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hub_request) -> [])
      ~input_serializer:(fun (request : delete_hub_request) ->
        Json_serializers.delete_hub_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteHub" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_hub_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hub_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHubContent = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hub_content_request) -> [])
      ~input_serializer:(fun (request : delete_hub_content_request) ->
        Json_serializers.delete_hub_content_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteHubContent" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_hub_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hub_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHubContentReference = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hub_content_reference_request) -> [])
      ~input_serializer:(fun (request : delete_hub_content_reference_request) ->
        Json_serializers.delete_hub_content_reference_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteHubContentReference" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_hub_content_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hub_content_reference_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHumanTaskUi = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_human_task_ui_request) -> [])
      ~input_serializer:(fun (request : delete_human_task_ui_request) ->
        Json_serializers.delete_human_task_ui_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteHumanTaskUi" ~service
      ~output_deserializer:Json_deserializers.delete_human_task_ui_response_of_yojson
      ~error_deserializer

  let request context (request : delete_human_task_ui_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_human_task_ui_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHyperParameterTuningJob = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hyper_parameter_tuning_job_request) -> [])
      ~input_serializer:(fun (request : delete_hyper_parameter_tuning_job_request) ->
        Json_serializers.delete_hyper_parameter_tuning_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteHyperParameterTuningJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteImage = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_image_request) -> [])
      ~input_serializer:(fun (request : delete_image_request) ->
        Json_serializers.delete_image_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteImage" ~service
      ~output_deserializer:Json_deserializers.delete_image_response_of_yojson ~error_deserializer

  let request context (request : delete_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteImageVersion = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_image_version_request) -> [])
      ~input_serializer:(fun (request : delete_image_version_request) ->
        Json_serializers.delete_image_version_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteImageVersion" ~service
      ~output_deserializer:Json_deserializers.delete_image_version_response_of_yojson
      ~error_deserializer

  let request context (request : delete_image_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_image_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInferenceComponent = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_inference_component_input) -> [])
      ~input_serializer:(fun (request : delete_inference_component_input) ->
        Json_serializers.delete_inference_component_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteInferenceComponent" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_inference_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_inference_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInferenceExperiment = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : delete_inference_experiment_request) ->
        Json_serializers.delete_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.delete_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_job_request) -> [])
      ~input_serializer:(fun (request : delete_job_request) ->
        Json_serializers.delete_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteJob" ~service
      ~output_deserializer:Json_deserializers.delete_job_response_of_yojson ~error_deserializer

  let request context (request : delete_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMlflowApp = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_mlflow_app_request) -> [])
      ~input_serializer:(fun (request : delete_mlflow_app_request) ->
        Json_serializers.delete_mlflow_app_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteMlflowApp" ~service
      ~output_deserializer:Json_deserializers.delete_mlflow_app_response_of_yojson
      ~error_deserializer

  let request context (request : delete_mlflow_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_mlflow_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMlflowTrackingServer = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : delete_mlflow_tracking_server_request) ->
        Json_serializers.delete_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.delete_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : delete_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModel = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_input) -> [])
      ~input_serializer:(fun (request : delete_model_input) ->
        Json_serializers.delete_model_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteModel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelBiasJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_bias_job_definition_request) -> [])
      ~input_serializer:(fun (request : delete_model_bias_job_definition_request) ->
        Json_serializers.delete_model_bias_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelBiasJobDefinition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_bias_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_bias_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelCard = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_card_request) -> [])
      ~input_serializer:(fun (request : delete_model_card_request) ->
        Json_serializers.delete_model_card_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelCard" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_card_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_card_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelExplainabilityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_explainability_job_definition_request) -> [])
      ~input_serializer:(fun (request : delete_model_explainability_job_definition_request) ->
        Json_serializers.delete_model_explainability_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelExplainabilityJobDefinition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_explainability_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_explainability_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelPackage = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_package_input) -> [])
      ~input_serializer:(fun (request : delete_model_package_input) ->
        Json_serializers.delete_model_package_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelPackage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_package_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_package_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelPackageGroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_package_group_input) -> [])
      ~input_serializer:(fun (request : delete_model_package_group_input) ->
        Json_serializers.delete_model_package_group_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelPackageGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_package_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_package_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelPackageGroupPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_package_group_policy_input) -> [])
      ~input_serializer:(fun (request : delete_model_package_group_policy_input) ->
        Json_serializers.delete_model_package_group_policy_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelPackageGroupPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_package_group_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_package_group_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_model_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : delete_model_quality_job_definition_request) ->
        Json_serializers.delete_model_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteModelQualityJobDefinition" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : delete_monitoring_schedule_request) ->
        Json_serializers.delete_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteMonitoringSchedule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotebookInstance = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : delete_notebook_instance_input) ->
        Json_serializers.delete_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteNotebookInstance" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotebookInstanceLifecycleConfig = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_notebook_instance_lifecycle_config_input) -> [])
      ~input_serializer:(fun (request : delete_notebook_instance_lifecycle_config_input) ->
        Json_serializers.delete_notebook_instance_lifecycle_config_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteNotebookInstanceLifecycleConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOptimizationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_optimization_job_request) -> [])
      ~input_serializer:(fun (request : delete_optimization_job_request) ->
        Json_serializers.delete_optimization_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteOptimizationJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_optimization_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_optimization_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePartnerApp = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_partner_app_request) -> [])
      ~input_serializer:(fun (request : delete_partner_app_request) ->
        Json_serializers.delete_partner_app_request_to_yojson request)
      ~shape_name:"SageMaker.DeletePartnerApp" ~service
      ~output_deserializer:Json_deserializers.delete_partner_app_response_of_yojson
      ~error_deserializer

  let request context (request : delete_partner_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_partner_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePipeline = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_pipeline_request) -> [])
      ~input_serializer:(fun (request : delete_pipeline_request) ->
        Json_serializers.delete_pipeline_request_to_yojson request)
      ~shape_name:"SageMaker.DeletePipeline" ~service
      ~output_deserializer:Json_deserializers.delete_pipeline_response_of_yojson ~error_deserializer

  let request context (request : delete_pipeline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pipeline_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProcessingJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_processing_job_request) -> [])
      ~input_serializer:(fun (request : delete_processing_job_request) ->
        Json_serializers.delete_processing_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteProcessingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_processing_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_processing_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProject = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_input) -> [])
      ~input_serializer:(fun (request : delete_project_input) ->
        Json_serializers.delete_project_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteProject" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSpace = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_space_request) -> [])
      ~input_serializer:(fun (request : delete_space_request) ->
        Json_serializers.delete_space_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteSpace" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_space_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_space_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStudioLifecycleConfig = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_studio_lifecycle_config_request) -> [])
      ~input_serializer:(fun (request : delete_studio_lifecycle_config_request) ->
        Json_serializers.delete_studio_lifecycle_config_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteStudioLifecycleConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tags_input) -> [])
      ~input_serializer:(fun (request : delete_tags_input) ->
        Json_serializers.delete_tags_input_to_yojson request)
      ~shape_name:"SageMaker.DeleteTags" ~service
      ~output_deserializer:Json_deserializers.delete_tags_output_of_yojson ~error_deserializer

  let request context (request : delete_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrainingJob = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_training_job_request) -> [])
      ~input_serializer:(fun (request : delete_training_job_request) ->
        Json_serializers.delete_training_job_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteTrainingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_training_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_training_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrial = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trial_request) -> [])
      ~input_serializer:(fun (request : delete_trial_request) ->
        Json_serializers.delete_trial_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteTrial" ~service
      ~output_deserializer:Json_deserializers.delete_trial_response_of_yojson ~error_deserializer

  let request context (request : delete_trial_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trial_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrialComponent = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trial_component_request) -> [])
      ~input_serializer:(fun (request : delete_trial_component_request) ->
        Json_serializers.delete_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteTrialComponent" ~service
      ~output_deserializer:Json_deserializers.delete_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : delete_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserProfile = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_profile_request) -> [])
      ~input_serializer:(fun (request : delete_user_profile_request) ->
        Json_serializers.delete_user_profile_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteUserProfile" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_user_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkforce = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workforce_request) -> [])
      ~input_serializer:(fun (request : delete_workforce_request) ->
        Json_serializers.delete_workforce_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteWorkforce" ~service
      ~output_deserializer:Json_deserializers.delete_workforce_response_of_yojson
      ~error_deserializer

  let request context (request : delete_workforce_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workforce_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkteam = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workteam_request) -> [])
      ~input_serializer:(fun (request : delete_workteam_request) ->
        Json_serializers.delete_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.DeleteWorkteam" ~service
      ~output_deserializer:Json_deserializers.delete_workteam_response_of_yojson ~error_deserializer

  let request context (request : delete_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterDevices = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_devices_request) -> [])
      ~input_serializer:(fun (request : deregister_devices_request) ->
        Json_serializers.deregister_devices_request_to_yojson request)
      ~shape_name:"SageMaker.DeregisterDevices" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deregister_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAction = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_action_request) -> [])
      ~input_serializer:(fun (request : describe_action_request) ->
        Json_serializers.describe_action_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAction" ~service
      ~output_deserializer:Json_deserializers.describe_action_response_of_yojson ~error_deserializer

  let request context (request : describe_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAIBenchmarkJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ai_benchmark_job_request) -> [])
      ~input_serializer:(fun (request : describe_ai_benchmark_job_request) ->
        Json_serializers.describe_ai_benchmark_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAIBenchmarkJob" ~service
      ~output_deserializer:Json_deserializers.describe_ai_benchmark_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_ai_benchmark_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ai_benchmark_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAIRecommendationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ai_recommendation_job_request) -> [])
      ~input_serializer:(fun (request : describe_ai_recommendation_job_request) ->
        Json_serializers.describe_ai_recommendation_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAIRecommendationJob" ~service
      ~output_deserializer:Json_deserializers.describe_ai_recommendation_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_ai_recommendation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ai_recommendation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAIWorkloadConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ai_workload_config_request) -> [])
      ~input_serializer:(fun (request : describe_ai_workload_config_request) ->
        Json_serializers.describe_ai_workload_config_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAIWorkloadConfig" ~service
      ~output_deserializer:Json_deserializers.describe_ai_workload_config_response_of_yojson
      ~error_deserializer

  let request context (request : describe_ai_workload_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ai_workload_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlgorithm = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_algorithm_input) -> [])
      ~input_serializer:(fun (request : describe_algorithm_input) ->
        Json_serializers.describe_algorithm_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeAlgorithm" ~service
      ~output_deserializer:Json_deserializers.describe_algorithm_output_of_yojson
      ~error_deserializer

  let request context (request : describe_algorithm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_algorithm_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApp = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_app_request) -> [])
      ~input_serializer:(fun (request : describe_app_request) ->
        Json_serializers.describe_app_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeApp" ~service
      ~output_deserializer:Json_deserializers.describe_app_response_of_yojson ~error_deserializer

  let request context (request : describe_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAppImageConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_app_image_config_request) -> [])
      ~input_serializer:(fun (request : describe_app_image_config_request) ->
        Json_serializers.describe_app_image_config_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAppImageConfig" ~service
      ~output_deserializer:Json_deserializers.describe_app_image_config_response_of_yojson
      ~error_deserializer

  let request context (request : describe_app_image_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_app_image_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeArtifact = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_artifact_request) -> [])
      ~input_serializer:(fun (request : describe_artifact_request) ->
        Json_serializers.describe_artifact_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeArtifact" ~service
      ~output_deserializer:Json_deserializers.describe_artifact_response_of_yojson
      ~error_deserializer

  let request context (request : describe_artifact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_artifact_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoMLJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_auto_ml_job_request) -> [])
      ~input_serializer:(fun (request : describe_auto_ml_job_request) ->
        Json_serializers.describe_auto_ml_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAutoMLJob" ~service
      ~output_deserializer:Json_deserializers.describe_auto_ml_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_auto_ml_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_auto_ml_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoMLJobV2 = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_auto_ml_job_v2_request) -> [])
      ~input_serializer:(fun (request : describe_auto_ml_job_v2_request) ->
        Json_serializers.describe_auto_ml_job_v2_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeAutoMLJobV2" ~service
      ~output_deserializer:Json_deserializers.describe_auto_ml_job_v2_response_of_yojson
      ~error_deserializer

  let request context (request : describe_auto_ml_job_v2_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_auto_ml_job_v2_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCluster = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cluster_request) -> [])
      ~input_serializer:(fun (request : describe_cluster_request) ->
        Json_serializers.describe_cluster_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeCluster" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClusterEvent = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cluster_event_request) -> [])
      ~input_serializer:(fun (request : describe_cluster_event_request) ->
        Json_serializers.describe_cluster_event_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeClusterEvent" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_event_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cluster_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClusterNode = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cluster_node_request) -> [])
      ~input_serializer:(fun (request : describe_cluster_node_request) ->
        Json_serializers.describe_cluster_node_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeClusterNode" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_node_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cluster_node_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_node_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClusterSchedulerConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cluster_scheduler_config_request) -> [])
      ~input_serializer:(fun (request : describe_cluster_scheduler_config_request) ->
        Json_serializers.describe_cluster_scheduler_config_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeClusterSchedulerConfig" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_scheduler_config_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCodeRepository = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_code_repository_input) -> [])
      ~input_serializer:(fun (request : describe_code_repository_input) ->
        Json_serializers.describe_code_repository_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeCodeRepository" ~service
      ~output_deserializer:Json_deserializers.describe_code_repository_output_of_yojson
      ~error_deserializer

  let request context (request : describe_code_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_code_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCompilationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_compilation_job_request) -> [])
      ~input_serializer:(fun (request : describe_compilation_job_request) ->
        Json_serializers.describe_compilation_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeCompilationJob" ~service
      ~output_deserializer:Json_deserializers.describe_compilation_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_compilation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_compilation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeComputeQuota = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_compute_quota_request) -> [])
      ~input_serializer:(fun (request : describe_compute_quota_request) ->
        Json_serializers.describe_compute_quota_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeComputeQuota" ~service
      ~output_deserializer:Json_deserializers.describe_compute_quota_response_of_yojson
      ~error_deserializer

  let request context (request : describe_compute_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_compute_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContext = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_context_request) -> [])
      ~input_serializer:(fun (request : describe_context_request) ->
        Json_serializers.describe_context_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeContext" ~service
      ~output_deserializer:Json_deserializers.describe_context_response_of_yojson
      ~error_deserializer

  let request context (request : describe_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_data_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : describe_data_quality_job_definition_request) ->
        Json_serializers.describe_data_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeDataQualityJobDefinition" ~service
      ~output_deserializer:
        Json_deserializers.describe_data_quality_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDevice = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_device_request) -> [])
      ~input_serializer:(fun (request : describe_device_request) ->
        Json_serializers.describe_device_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeDevice" ~service
      ~output_deserializer:Json_deserializers.describe_device_response_of_yojson ~error_deserializer

  let request context (request : describe_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDeviceFleet = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_device_fleet_request) -> [])
      ~input_serializer:(fun (request : describe_device_fleet_request) ->
        Json_serializers.describe_device_fleet_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeDeviceFleet" ~service
      ~output_deserializer:Json_deserializers.describe_device_fleet_response_of_yojson
      ~error_deserializer

  let request context (request : describe_device_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_device_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDomain = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_domain_request) -> [])
      ~input_serializer:(fun (request : describe_domain_request) ->
        Json_serializers.describe_domain_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeDomain" ~service
      ~output_deserializer:Json_deserializers.describe_domain_response_of_yojson ~error_deserializer

  let request context (request : describe_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEdgeDeploymentPlan = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_edge_deployment_plan_request) -> [])
      ~input_serializer:(fun (request : describe_edge_deployment_plan_request) ->
        Json_serializers.describe_edge_deployment_plan_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeEdgeDeploymentPlan" ~service
      ~output_deserializer:Json_deserializers.describe_edge_deployment_plan_response_of_yojson
      ~error_deserializer

  let request context (request : describe_edge_deployment_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_edge_deployment_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEdgePackagingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_edge_packaging_job_request) -> [])
      ~input_serializer:(fun (request : describe_edge_packaging_job_request) ->
        Json_serializers.describe_edge_packaging_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeEdgePackagingJob" ~service
      ~output_deserializer:Json_deserializers.describe_edge_packaging_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_edge_packaging_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_edge_packaging_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_input) -> [])
      ~input_serializer:(fun (request : describe_endpoint_input) ->
        Json_serializers.describe_endpoint_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeEndpoint" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_output_of_yojson ~error_deserializer

  let request context (request : describe_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpointConfig = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_config_input) -> [])
      ~input_serializer:(fun (request : describe_endpoint_config_input) ->
        Json_serializers.describe_endpoint_config_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeEndpointConfig" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_config_output_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExperiment = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_experiment_request) -> [])
      ~input_serializer:(fun (request : describe_experiment_request) ->
        Json_serializers.describe_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeExperiment" ~service
      ~output_deserializer:Json_deserializers.describe_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : describe_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFeatureGroup = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_feature_group_request) -> [])
      ~input_serializer:(fun (request : describe_feature_group_request) ->
        Json_serializers.describe_feature_group_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeFeatureGroup" ~service
      ~output_deserializer:Json_deserializers.describe_feature_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_feature_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_feature_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFeatureMetadata = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_feature_metadata_request) -> [])
      ~input_serializer:(fun (request : describe_feature_metadata_request) ->
        Json_serializers.describe_feature_metadata_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeFeatureMetadata" ~service
      ~output_deserializer:Json_deserializers.describe_feature_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : describe_feature_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_feature_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFlowDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_flow_definition_request) -> [])
      ~input_serializer:(fun (request : describe_flow_definition_request) ->
        Json_serializers.describe_flow_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeFlowDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_flow_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_flow_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_flow_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHub = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hub_request) -> [])
      ~input_serializer:(fun (request : describe_hub_request) ->
        Json_serializers.describe_hub_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeHub" ~service
      ~output_deserializer:Json_deserializers.describe_hub_response_of_yojson ~error_deserializer

  let request context (request : describe_hub_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hub_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHubContent = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hub_content_request) -> [])
      ~input_serializer:(fun (request : describe_hub_content_request) ->
        Json_serializers.describe_hub_content_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeHubContent" ~service
      ~output_deserializer:Json_deserializers.describe_hub_content_response_of_yojson
      ~error_deserializer

  let request context (request : describe_hub_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hub_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHumanTaskUi = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_human_task_ui_request) -> [])
      ~input_serializer:(fun (request : describe_human_task_ui_request) ->
        Json_serializers.describe_human_task_ui_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeHumanTaskUi" ~service
      ~output_deserializer:Json_deserializers.describe_human_task_ui_response_of_yojson
      ~error_deserializer

  let request context (request : describe_human_task_ui_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_human_task_ui_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHyperParameterTuningJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_hyper_parameter_tuning_job_request) -> [])
      ~input_serializer:(fun (request : describe_hyper_parameter_tuning_job_request) ->
        Json_serializers.describe_hyper_parameter_tuning_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeHyperParameterTuningJob" ~service
      ~output_deserializer:Json_deserializers.describe_hyper_parameter_tuning_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImage = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_request) -> [])
      ~input_serializer:(fun (request : describe_image_request) ->
        Json_serializers.describe_image_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeImage" ~service
      ~output_deserializer:Json_deserializers.describe_image_response_of_yojson ~error_deserializer

  let request context (request : describe_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageVersion = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_version_request) -> [])
      ~input_serializer:(fun (request : describe_image_version_request) ->
        Json_serializers.describe_image_version_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeImageVersion" ~service
      ~output_deserializer:Json_deserializers.describe_image_version_response_of_yojson
      ~error_deserializer

  let request context (request : describe_image_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInferenceComponent = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inference_component_input) -> [])
      ~input_serializer:(fun (request : describe_inference_component_input) ->
        Json_serializers.describe_inference_component_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeInferenceComponent" ~service
      ~output_deserializer:Json_deserializers.describe_inference_component_output_of_yojson
      ~error_deserializer

  let request context (request : describe_inference_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inference_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInferenceExperiment = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : describe_inference_experiment_request) ->
        Json_serializers.describe_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.describe_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : describe_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInferenceRecommendationsJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inference_recommendations_job_request) -> [])
      ~input_serializer:(fun (request : describe_inference_recommendations_job_request) ->
        Json_serializers.describe_inference_recommendations_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeInferenceRecommendationsJob" ~service
      ~output_deserializer:
        Json_deserializers.describe_inference_recommendations_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_inference_recommendations_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inference_recommendations_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_job_request) -> [])
      ~input_serializer:(fun (request : describe_job_request) ->
        Json_serializers.describe_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeJob" ~service
      ~output_deserializer:Json_deserializers.describe_job_response_of_yojson ~error_deserializer

  let request context (request : describe_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeJobSchemaVersion = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_job_schema_version_request) -> [])
      ~input_serializer:(fun (request : describe_job_schema_version_request) ->
        Json_serializers.describe_job_schema_version_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeJobSchemaVersion" ~service
      ~output_deserializer:Json_deserializers.describe_job_schema_version_response_of_yojson
      ~error_deserializer

  let request context (request : describe_job_schema_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_job_schema_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLabelingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_labeling_job_request) -> [])
      ~input_serializer:(fun (request : describe_labeling_job_request) ->
        Json_serializers.describe_labeling_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeLabelingJob" ~service
      ~output_deserializer:Json_deserializers.describe_labeling_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_labeling_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_labeling_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLineageGroup = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_lineage_group_request) -> [])
      ~input_serializer:(fun (request : describe_lineage_group_request) ->
        Json_serializers.describe_lineage_group_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeLineageGroup" ~service
      ~output_deserializer:Json_deserializers.describe_lineage_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_lineage_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_lineage_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMlflowApp = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_mlflow_app_request) -> [])
      ~input_serializer:(fun (request : describe_mlflow_app_request) ->
        Json_serializers.describe_mlflow_app_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeMlflowApp" ~service
      ~output_deserializer:Json_deserializers.describe_mlflow_app_response_of_yojson
      ~error_deserializer

  let request context (request : describe_mlflow_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_mlflow_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMlflowTrackingServer = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : describe_mlflow_tracking_server_request) ->
        Json_serializers.describe_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.describe_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : describe_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModel = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_input) -> [])
      ~input_serializer:(fun (request : describe_model_input) ->
        Json_serializers.describe_model_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeModel" ~service
      ~output_deserializer:Json_deserializers.describe_model_output_of_yojson ~error_deserializer

  let request context (request : describe_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelBiasJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_bias_job_definition_request) -> [])
      ~input_serializer:(fun (request : describe_model_bias_job_definition_request) ->
        Json_serializers.describe_model_bias_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelBiasJobDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_model_bias_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_bias_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_bias_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelCard = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_card_request) -> [])
      ~input_serializer:(fun (request : describe_model_card_request) ->
        Json_serializers.describe_model_card_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelCard" ~service
      ~output_deserializer:Json_deserializers.describe_model_card_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_card_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_card_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelCardExportJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_card_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_model_card_export_job_request) ->
        Json_serializers.describe_model_card_export_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelCardExportJob" ~service
      ~output_deserializer:Json_deserializers.describe_model_card_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_card_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_card_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelExplainabilityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_explainability_job_definition_request) -> [])
      ~input_serializer:(fun (request : describe_model_explainability_job_definition_request) ->
        Json_serializers.describe_model_explainability_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelExplainabilityJobDefinition" ~service
      ~output_deserializer:
        Json_deserializers.describe_model_explainability_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_explainability_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_explainability_job_definition_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelPackage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_package_input) -> [])
      ~input_serializer:(fun (request : describe_model_package_input) ->
        Json_serializers.describe_model_package_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelPackage" ~service
      ~output_deserializer:Json_deserializers.describe_model_package_output_of_yojson
      ~error_deserializer

  let request context (request : describe_model_package_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_package_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelPackageGroup = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_package_group_input) -> [])
      ~input_serializer:(fun (request : describe_model_package_group_input) ->
        Json_serializers.describe_model_package_group_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelPackageGroup" ~service
      ~output_deserializer:Json_deserializers.describe_model_package_group_output_of_yojson
      ~error_deserializer

  let request context (request : describe_model_package_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_package_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelQualityJobDefinition = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_model_quality_job_definition_request) -> [])
      ~input_serializer:(fun (request : describe_model_quality_job_definition_request) ->
        Json_serializers.describe_model_quality_job_definition_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeModelQualityJobDefinition" ~service
      ~output_deserializer:
        Json_deserializers.describe_model_quality_job_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_quality_job_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_quality_job_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : describe_monitoring_schedule_request) ->
        Json_serializers.describe_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeMonitoringSchedule" ~service
      ~output_deserializer:Json_deserializers.describe_monitoring_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : describe_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNotebookInstance = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : describe_notebook_instance_input) ->
        Json_serializers.describe_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeNotebookInstance" ~service
      ~output_deserializer:Json_deserializers.describe_notebook_instance_output_of_yojson
      ~error_deserializer

  let request context (request : describe_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNotebookInstanceLifecycleConfig = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_notebook_instance_lifecycle_config_input) -> [])
      ~input_serializer:(fun (request : describe_notebook_instance_lifecycle_config_input) ->
        Json_serializers.describe_notebook_instance_lifecycle_config_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeNotebookInstanceLifecycleConfig" ~service
      ~output_deserializer:
        Json_deserializers.describe_notebook_instance_lifecycle_config_output_of_yojson
      ~error_deserializer

  let request context (request : describe_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOptimizationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_optimization_job_request) -> [])
      ~input_serializer:(fun (request : describe_optimization_job_request) ->
        Json_serializers.describe_optimization_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeOptimizationJob" ~service
      ~output_deserializer:Json_deserializers.describe_optimization_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_optimization_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_optimization_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePartnerApp = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_partner_app_request) -> [])
      ~input_serializer:(fun (request : describe_partner_app_request) ->
        Json_serializers.describe_partner_app_request_to_yojson request)
      ~shape_name:"SageMaker.DescribePartnerApp" ~service
      ~output_deserializer:Json_deserializers.describe_partner_app_response_of_yojson
      ~error_deserializer

  let request context (request : describe_partner_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_partner_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePipeline = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pipeline_request) -> [])
      ~input_serializer:(fun (request : describe_pipeline_request) ->
        Json_serializers.describe_pipeline_request_to_yojson request)
      ~shape_name:"SageMaker.DescribePipeline" ~service
      ~output_deserializer:Json_deserializers.describe_pipeline_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pipeline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pipeline_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePipelineDefinitionForExecution = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pipeline_definition_for_execution_request) -> [])
      ~input_serializer:(fun (request : describe_pipeline_definition_for_execution_request) ->
        Json_serializers.describe_pipeline_definition_for_execution_request_to_yojson request)
      ~shape_name:"SageMaker.DescribePipelineDefinitionForExecution" ~service
      ~output_deserializer:
        Json_deserializers.describe_pipeline_definition_for_execution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pipeline_definition_for_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pipeline_definition_for_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePipelineExecution = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pipeline_execution_request) -> [])
      ~input_serializer:(fun (request : describe_pipeline_execution_request) ->
        Json_serializers.describe_pipeline_execution_request_to_yojson request)
      ~shape_name:"SageMaker.DescribePipelineExecution" ~service
      ~output_deserializer:Json_deserializers.describe_pipeline_execution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pipeline_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pipeline_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProcessingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_processing_job_request) -> [])
      ~input_serializer:(fun (request : describe_processing_job_request) ->
        Json_serializers.describe_processing_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeProcessingJob" ~service
      ~output_deserializer:Json_deserializers.describe_processing_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_processing_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_processing_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProject = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_project_input) -> [])
      ~input_serializer:(fun (request : describe_project_input) ->
        Json_serializers.describe_project_input_to_yojson request)
      ~shape_name:"SageMaker.DescribeProject" ~service
      ~output_deserializer:Json_deserializers.describe_project_output_of_yojson ~error_deserializer

  let request context (request : describe_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReservedCapacity = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_reserved_capacity_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_capacity_request) ->
        Json_serializers.describe_reserved_capacity_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeReservedCapacity" ~service
      ~output_deserializer:Json_deserializers.describe_reserved_capacity_response_of_yojson
      ~error_deserializer

  let request context (request : describe_reserved_capacity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_capacity_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpace = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_space_request) -> [])
      ~input_serializer:(fun (request : describe_space_request) ->
        Json_serializers.describe_space_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeSpace" ~service
      ~output_deserializer:Json_deserializers.describe_space_response_of_yojson ~error_deserializer

  let request context (request : describe_space_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_space_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStudioLifecycleConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_studio_lifecycle_config_request) -> [])
      ~input_serializer:(fun (request : describe_studio_lifecycle_config_request) ->
        Json_serializers.describe_studio_lifecycle_config_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeStudioLifecycleConfig" ~service
      ~output_deserializer:Json_deserializers.describe_studio_lifecycle_config_response_of_yojson
      ~error_deserializer

  let request context (request : describe_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_studio_lifecycle_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSubscribedWorkteam = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_subscribed_workteam_request) -> [])
      ~input_serializer:(fun (request : describe_subscribed_workteam_request) ->
        Json_serializers.describe_subscribed_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeSubscribedWorkteam" ~service
      ~output_deserializer:Json_deserializers.describe_subscribed_workteam_response_of_yojson
      ~error_deserializer

  let request context (request : describe_subscribed_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subscribed_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrainingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_training_job_request) -> [])
      ~input_serializer:(fun (request : describe_training_job_request) ->
        Json_serializers.describe_training_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTrainingJob" ~service
      ~output_deserializer:Json_deserializers.describe_training_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_training_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_training_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrainingPlan = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_training_plan_request) -> [])
      ~input_serializer:(fun (request : describe_training_plan_request) ->
        Json_serializers.describe_training_plan_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTrainingPlan" ~service
      ~output_deserializer:Json_deserializers.describe_training_plan_response_of_yojson
      ~error_deserializer

  let request context (request : describe_training_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_training_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrainingPlanExtensionHistory = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_training_plan_extension_history_request) -> [])
      ~input_serializer:(fun (request : describe_training_plan_extension_history_request) ->
        Json_serializers.describe_training_plan_extension_history_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTrainingPlanExtensionHistory" ~service
      ~output_deserializer:
        Json_deserializers.describe_training_plan_extension_history_response_of_yojson
      ~error_deserializer

  let request context (request : describe_training_plan_extension_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_training_plan_extension_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransformJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_transform_job_request) -> [])
      ~input_serializer:(fun (request : describe_transform_job_request) ->
        Json_serializers.describe_transform_job_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTransformJob" ~service
      ~output_deserializer:Json_deserializers.describe_transform_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_transform_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transform_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrial = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_trial_request) -> [])
      ~input_serializer:(fun (request : describe_trial_request) ->
        Json_serializers.describe_trial_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTrial" ~service
      ~output_deserializer:Json_deserializers.describe_trial_response_of_yojson ~error_deserializer

  let request context (request : describe_trial_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trial_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrialComponent = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_trial_component_request) -> [])
      ~input_serializer:(fun (request : describe_trial_component_request) ->
        Json_serializers.describe_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeTrialComponent" ~service
      ~output_deserializer:Json_deserializers.describe_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : describe_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUserProfile = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_profile_request) -> [])
      ~input_serializer:(fun (request : describe_user_profile_request) ->
        Json_serializers.describe_user_profile_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeUserProfile" ~service
      ~output_deserializer:Json_deserializers.describe_user_profile_response_of_yojson
      ~error_deserializer

  let request context (request : describe_user_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkforce = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workforce_request) -> [])
      ~input_serializer:(fun (request : describe_workforce_request) ->
        Json_serializers.describe_workforce_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeWorkforce" ~service
      ~output_deserializer:Json_deserializers.describe_workforce_response_of_yojson
      ~error_deserializer

  let request context (request : describe_workforce_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workforce_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkteam = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_workteam_request) -> [])
      ~input_serializer:(fun (request : describe_workteam_request) ->
        Json_serializers.describe_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.DescribeWorkteam" ~service
      ~output_deserializer:Json_deserializers.describe_workteam_response_of_yojson
      ~error_deserializer

  let request context (request : describe_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachClusterNodeVolume = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_cluster_node_volume_request) -> [])
      ~input_serializer:(fun (request : detach_cluster_node_volume_request) ->
        Json_serializers.detach_cluster_node_volume_request_to_yojson request)
      ~shape_name:"SageMaker.DetachClusterNodeVolume" ~service
      ~output_deserializer:Json_deserializers.detach_cluster_node_volume_response_of_yojson
      ~error_deserializer

  let request context (request : detach_cluster_node_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_cluster_node_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableSagemakerServicecatalogPortfolio = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_sagemaker_servicecatalog_portfolio_input) -> [])
      ~input_serializer:(fun (request : disable_sagemaker_servicecatalog_portfolio_input) ->
        Json_serializers.disable_sagemaker_servicecatalog_portfolio_input_to_yojson request)
      ~shape_name:"SageMaker.DisableSagemakerServicecatalogPortfolio" ~service
      ~output_deserializer:
        Json_deserializers.disable_sagemaker_servicecatalog_portfolio_output_of_yojson
      ~error_deserializer

  let request context (request : disable_sagemaker_servicecatalog_portfolio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_sagemaker_servicecatalog_portfolio_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateTrialComponent = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_trial_component_request) -> [])
      ~input_serializer:(fun (request : disassociate_trial_component_request) ->
        Json_serializers.disassociate_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.DisassociateTrialComponent" ~service
      ~output_deserializer:Json_deserializers.disassociate_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableSagemakerServicecatalogPortfolio = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_sagemaker_servicecatalog_portfolio_input) -> [])
      ~input_serializer:(fun (request : enable_sagemaker_servicecatalog_portfolio_input) ->
        Json_serializers.enable_sagemaker_servicecatalog_portfolio_input_to_yojson request)
      ~shape_name:"SageMaker.EnableSagemakerServicecatalogPortfolio" ~service
      ~output_deserializer:
        Json_deserializers.enable_sagemaker_servicecatalog_portfolio_output_of_yojson
      ~error_deserializer

  let request context (request : enable_sagemaker_servicecatalog_portfolio_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_sagemaker_servicecatalog_portfolio_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExtendTrainingPlan = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : extend_training_plan_request) -> [])
      ~input_serializer:(fun (request : extend_training_plan_request) ->
        Json_serializers.extend_training_plan_request_to_yojson request)
      ~shape_name:"SageMaker.ExtendTrainingPlan" ~service
      ~output_deserializer:Json_deserializers.extend_training_plan_response_of_yojson
      ~error_deserializer

  let request context (request : extend_training_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : extend_training_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeviceFleetReport = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_device_fleet_report_request) -> [])
      ~input_serializer:(fun (request : get_device_fleet_report_request) ->
        Json_serializers.get_device_fleet_report_request_to_yojson request)
      ~shape_name:"SageMaker.GetDeviceFleetReport" ~service
      ~output_deserializer:Json_deserializers.get_device_fleet_report_response_of_yojson
      ~error_deserializer

  let request context (request : get_device_fleet_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_device_fleet_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLineageGroupPolicy = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_lineage_group_policy_request) -> [])
      ~input_serializer:(fun (request : get_lineage_group_policy_request) ->
        Json_serializers.get_lineage_group_policy_request_to_yojson request)
      ~shape_name:"SageMaker.GetLineageGroupPolicy" ~service
      ~output_deserializer:Json_deserializers.get_lineage_group_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_lineage_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lineage_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetModelPackageGroupPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_model_package_group_policy_input) -> [])
      ~input_serializer:(fun (request : get_model_package_group_policy_input) ->
        Json_serializers.get_model_package_group_policy_input_to_yojson request)
      ~shape_name:"SageMaker.GetModelPackageGroupPolicy" ~service
      ~output_deserializer:Json_deserializers.get_model_package_group_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_model_package_group_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_model_package_group_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSagemakerServicecatalogPortfolioStatus = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_sagemaker_servicecatalog_portfolio_status_input) -> [])
      ~input_serializer:(fun (request : get_sagemaker_servicecatalog_portfolio_status_input) ->
        Json_serializers.get_sagemaker_servicecatalog_portfolio_status_input_to_yojson request)
      ~shape_name:"SageMaker.GetSagemakerServicecatalogPortfolioStatus" ~service
      ~output_deserializer:
        Json_deserializers.get_sagemaker_servicecatalog_portfolio_status_output_of_yojson
      ~error_deserializer

  let request context (request : get_sagemaker_servicecatalog_portfolio_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sagemaker_servicecatalog_portfolio_status_input)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetScalingConfigurationRecommendation = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_scaling_configuration_recommendation_request) -> [])
      ~input_serializer:(fun (request : get_scaling_configuration_recommendation_request) ->
        Json_serializers.get_scaling_configuration_recommendation_request_to_yojson request)
      ~shape_name:"SageMaker.GetScalingConfigurationRecommendation" ~service
      ~output_deserializer:
        Json_deserializers.get_scaling_configuration_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : get_scaling_configuration_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scaling_configuration_recommendation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSearchSuggestions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_search_suggestions_request) -> [])
      ~input_serializer:(fun (request : get_search_suggestions_request) ->
        Json_serializers.get_search_suggestions_request_to_yojson request)
      ~shape_name:"SageMaker.GetSearchSuggestions" ~service
      ~output_deserializer:Json_deserializers.get_search_suggestions_response_of_yojson
      ~error_deserializer

  let request context (request : get_search_suggestions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_search_suggestions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportHubContent = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_hub_content_request) -> [])
      ~input_serializer:(fun (request : import_hub_content_request) ->
        Json_serializers.import_hub_content_request_to_yojson request)
      ~shape_name:"SageMaker.ImportHubContent" ~service
      ~output_deserializer:Json_deserializers.import_hub_content_response_of_yojson
      ~error_deserializer

  let request context (request : import_hub_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_hub_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListActions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_actions_request) -> [])
      ~input_serializer:(fun (request : list_actions_request) ->
        Json_serializers.list_actions_request_to_yojson request)
      ~shape_name:"SageMaker.ListActions" ~service
      ~output_deserializer:Json_deserializers.list_actions_response_of_yojson ~error_deserializer

  let request context (request : list_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_actions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAIBenchmarkJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ai_benchmark_jobs_request) -> [])
      ~input_serializer:(fun (request : list_ai_benchmark_jobs_request) ->
        Json_serializers.list_ai_benchmark_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListAIBenchmarkJobs" ~service
      ~output_deserializer:Json_deserializers.list_ai_benchmark_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_ai_benchmark_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ai_benchmark_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAIRecommendationJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ai_recommendation_jobs_request) -> [])
      ~input_serializer:(fun (request : list_ai_recommendation_jobs_request) ->
        Json_serializers.list_ai_recommendation_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListAIRecommendationJobs" ~service
      ~output_deserializer:Json_deserializers.list_ai_recommendation_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_ai_recommendation_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ai_recommendation_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAIWorkloadConfigs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ai_workload_configs_request) -> [])
      ~input_serializer:(fun (request : list_ai_workload_configs_request) ->
        Json_serializers.list_ai_workload_configs_request_to_yojson request)
      ~shape_name:"SageMaker.ListAIWorkloadConfigs" ~service
      ~output_deserializer:Json_deserializers.list_ai_workload_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_ai_workload_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ai_workload_configs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAlgorithms = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_algorithms_input) -> [])
      ~input_serializer:(fun (request : list_algorithms_input) ->
        Json_serializers.list_algorithms_input_to_yojson request)
      ~shape_name:"SageMaker.ListAlgorithms" ~service
      ~output_deserializer:Json_deserializers.list_algorithms_output_of_yojson ~error_deserializer

  let request context (request : list_algorithms_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_algorithms_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAliases = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aliases_request) -> [])
      ~input_serializer:(fun (request : list_aliases_request) ->
        Json_serializers.list_aliases_request_to_yojson request)
      ~shape_name:"SageMaker.ListAliases" ~service
      ~output_deserializer:Json_deserializers.list_aliases_response_of_yojson ~error_deserializer

  let request context (request : list_aliases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aliases_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAppImageConfigs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_app_image_configs_request) -> [])
      ~input_serializer:(fun (request : list_app_image_configs_request) ->
        Json_serializers.list_app_image_configs_request_to_yojson request)
      ~shape_name:"SageMaker.ListAppImageConfigs" ~service
      ~output_deserializer:Json_deserializers.list_app_image_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_app_image_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_app_image_configs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApps = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_apps_request) -> [])
      ~input_serializer:(fun (request : list_apps_request) ->
        Json_serializers.list_apps_request_to_yojson request)
      ~shape_name:"SageMaker.ListApps" ~service
      ~output_deserializer:Json_deserializers.list_apps_response_of_yojson ~error_deserializer

  let request context (request : list_apps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_apps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListArtifacts = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_artifacts_request) -> [])
      ~input_serializer:(fun (request : list_artifacts_request) ->
        Json_serializers.list_artifacts_request_to_yojson request)
      ~shape_name:"SageMaker.ListArtifacts" ~service
      ~output_deserializer:Json_deserializers.list_artifacts_response_of_yojson ~error_deserializer

  let request context (request : list_artifacts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_artifacts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssociations = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_associations_request) -> [])
      ~input_serializer:(fun (request : list_associations_request) ->
        Json_serializers.list_associations_request_to_yojson request)
      ~shape_name:"SageMaker.ListAssociations" ~service
      ~output_deserializer:Json_deserializers.list_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAutoMLJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_auto_ml_jobs_request) -> [])
      ~input_serializer:(fun (request : list_auto_ml_jobs_request) ->
        Json_serializers.list_auto_ml_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListAutoMLJobs" ~service
      ~output_deserializer:Json_deserializers.list_auto_ml_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_auto_ml_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_auto_ml_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCandidatesForAutoMLJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_candidates_for_auto_ml_job_request) -> [])
      ~input_serializer:(fun (request : list_candidates_for_auto_ml_job_request) ->
        Json_serializers.list_candidates_for_auto_ml_job_request_to_yojson request)
      ~shape_name:"SageMaker.ListCandidatesForAutoMLJob" ~service
      ~output_deserializer:Json_deserializers.list_candidates_for_auto_ml_job_response_of_yojson
      ~error_deserializer

  let request context (request : list_candidates_for_auto_ml_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_candidates_for_auto_ml_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusterEvents = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cluster_events_request) -> [])
      ~input_serializer:(fun (request : list_cluster_events_request) ->
        Json_serializers.list_cluster_events_request_to_yojson request)
      ~shape_name:"SageMaker.ListClusterEvents" ~service
      ~output_deserializer:Json_deserializers.list_cluster_events_response_of_yojson
      ~error_deserializer

  let request context (request : list_cluster_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cluster_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusterNodes = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cluster_nodes_request) -> [])
      ~input_serializer:(fun (request : list_cluster_nodes_request) ->
        Json_serializers.list_cluster_nodes_request_to_yojson request)
      ~shape_name:"SageMaker.ListClusterNodes" ~service
      ~output_deserializer:Json_deserializers.list_cluster_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : list_cluster_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cluster_nodes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusters = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_clusters_request) -> [])
      ~input_serializer:(fun (request : list_clusters_request) ->
        Json_serializers.list_clusters_request_to_yojson request)
      ~shape_name:"SageMaker.ListClusters" ~service
      ~output_deserializer:Json_deserializers.list_clusters_response_of_yojson ~error_deserializer

  let request context (request : list_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_clusters_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusterSchedulerConfigs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cluster_scheduler_configs_request) -> [])
      ~input_serializer:(fun (request : list_cluster_scheduler_configs_request) ->
        Json_serializers.list_cluster_scheduler_configs_request_to_yojson request)
      ~shape_name:"SageMaker.ListClusterSchedulerConfigs" ~service
      ~output_deserializer:Json_deserializers.list_cluster_scheduler_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_cluster_scheduler_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cluster_scheduler_configs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCodeRepositories = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_code_repositories_input) -> [])
      ~input_serializer:(fun (request : list_code_repositories_input) ->
        Json_serializers.list_code_repositories_input_to_yojson request)
      ~shape_name:"SageMaker.ListCodeRepositories" ~service
      ~output_deserializer:Json_deserializers.list_code_repositories_output_of_yojson
      ~error_deserializer

  let request context (request : list_code_repositories_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_code_repositories_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListCompilationJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compilation_jobs_request) -> [])
      ~input_serializer:(fun (request : list_compilation_jobs_request) ->
        Json_serializers.list_compilation_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListCompilationJobs" ~service
      ~output_deserializer:Json_deserializers.list_compilation_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_compilation_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compilation_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListComputeQuotas = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compute_quotas_request) -> [])
      ~input_serializer:(fun (request : list_compute_quotas_request) ->
        Json_serializers.list_compute_quotas_request_to_yojson request)
      ~shape_name:"SageMaker.ListComputeQuotas" ~service
      ~output_deserializer:Json_deserializers.list_compute_quotas_response_of_yojson
      ~error_deserializer

  let request context (request : list_compute_quotas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compute_quotas_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListContexts = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_contexts_request) -> [])
      ~input_serializer:(fun (request : list_contexts_request) ->
        Json_serializers.list_contexts_request_to_yojson request)
      ~shape_name:"SageMaker.ListContexts" ~service
      ~output_deserializer:Json_deserializers.list_contexts_response_of_yojson ~error_deserializer

  let request context (request : list_contexts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_contexts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDataQualityJobDefinitions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_job_definitions_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_job_definitions_request) ->
        Json_serializers.list_data_quality_job_definitions_request_to_yojson request)
      ~shape_name:"SageMaker.ListDataQualityJobDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_data_quality_job_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_job_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_job_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDeviceFleets = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_device_fleets_request) -> [])
      ~input_serializer:(fun (request : list_device_fleets_request) ->
        Json_serializers.list_device_fleets_request_to_yojson request)
      ~shape_name:"SageMaker.ListDeviceFleets" ~service
      ~output_deserializer:Json_deserializers.list_device_fleets_response_of_yojson
      ~error_deserializer

  let request context (request : list_device_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_device_fleets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDevices = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_devices_request) -> [])
      ~input_serializer:(fun (request : list_devices_request) ->
        Json_serializers.list_devices_request_to_yojson request)
      ~shape_name:"SageMaker.ListDevices" ~service
      ~output_deserializer:Json_deserializers.list_devices_response_of_yojson ~error_deserializer

  let request context (request : list_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDomains = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_domains_request) -> [])
      ~input_serializer:(fun (request : list_domains_request) ->
        Json_serializers.list_domains_request_to_yojson request)
      ~shape_name:"SageMaker.ListDomains" ~service
      ~output_deserializer:Json_deserializers.list_domains_response_of_yojson ~error_deserializer

  let request context (request : list_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_domains_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEdgeDeploymentPlans = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_edge_deployment_plans_request) -> [])
      ~input_serializer:(fun (request : list_edge_deployment_plans_request) ->
        Json_serializers.list_edge_deployment_plans_request_to_yojson request)
      ~shape_name:"SageMaker.ListEdgeDeploymentPlans" ~service
      ~output_deserializer:Json_deserializers.list_edge_deployment_plans_response_of_yojson
      ~error_deserializer

  let request context (request : list_edge_deployment_plans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_edge_deployment_plans_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEdgePackagingJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_edge_packaging_jobs_request) -> [])
      ~input_serializer:(fun (request : list_edge_packaging_jobs_request) ->
        Json_serializers.list_edge_packaging_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListEdgePackagingJobs" ~service
      ~output_deserializer:Json_deserializers.list_edge_packaging_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_edge_packaging_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_edge_packaging_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEndpointConfigs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_endpoint_configs_input) -> [])
      ~input_serializer:(fun (request : list_endpoint_configs_input) ->
        Json_serializers.list_endpoint_configs_input_to_yojson request)
      ~shape_name:"SageMaker.ListEndpointConfigs" ~service
      ~output_deserializer:Json_deserializers.list_endpoint_configs_output_of_yojson
      ~error_deserializer

  let request context (request : list_endpoint_configs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoint_configs_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_endpoints_input) -> [])
      ~input_serializer:(fun (request : list_endpoints_input) ->
        Json_serializers.list_endpoints_input_to_yojson request)
      ~shape_name:"SageMaker.ListEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_endpoints_output_of_yojson ~error_deserializer

  let request context (request : list_endpoints_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoints_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListExperiments = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_experiments_request) -> [])
      ~input_serializer:(fun (request : list_experiments_request) ->
        Json_serializers.list_experiments_request_to_yojson request)
      ~shape_name:"SageMaker.ListExperiments" ~service
      ~output_deserializer:Json_deserializers.list_experiments_response_of_yojson
      ~error_deserializer

  let request context (request : list_experiments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_experiments_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFeatureGroups = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_feature_groups_request) -> [])
      ~input_serializer:(fun (request : list_feature_groups_request) ->
        Json_serializers.list_feature_groups_request_to_yojson request)
      ~shape_name:"SageMaker.ListFeatureGroups" ~service
      ~output_deserializer:Json_deserializers.list_feature_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_feature_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_feature_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFlowDefinitions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flow_definitions_request) -> [])
      ~input_serializer:(fun (request : list_flow_definitions_request) ->
        Json_serializers.list_flow_definitions_request_to_yojson request)
      ~shape_name:"SageMaker.ListFlowDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_flow_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_flow_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flow_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHubContents = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hub_contents_request) -> [])
      ~input_serializer:(fun (request : list_hub_contents_request) ->
        Json_serializers.list_hub_contents_request_to_yojson request)
      ~shape_name:"SageMaker.ListHubContents" ~service
      ~output_deserializer:Json_deserializers.list_hub_contents_response_of_yojson
      ~error_deserializer

  let request context (request : list_hub_contents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hub_contents_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHubContentVersions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hub_content_versions_request) -> [])
      ~input_serializer:(fun (request : list_hub_content_versions_request) ->
        Json_serializers.list_hub_content_versions_request_to_yojson request)
      ~shape_name:"SageMaker.ListHubContentVersions" ~service
      ~output_deserializer:Json_deserializers.list_hub_content_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_hub_content_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hub_content_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHubs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hubs_request) -> [])
      ~input_serializer:(fun (request : list_hubs_request) ->
        Json_serializers.list_hubs_request_to_yojson request)
      ~shape_name:"SageMaker.ListHubs" ~service
      ~output_deserializer:Json_deserializers.list_hubs_response_of_yojson ~error_deserializer

  let request context (request : list_hubs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hubs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHumanTaskUis = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_human_task_uis_request) -> [])
      ~input_serializer:(fun (request : list_human_task_uis_request) ->
        Json_serializers.list_human_task_uis_request_to_yojson request)
      ~shape_name:"SageMaker.ListHumanTaskUis" ~service
      ~output_deserializer:Json_deserializers.list_human_task_uis_response_of_yojson
      ~error_deserializer

  let request context (request : list_human_task_uis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_human_task_uis_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListHyperParameterTuningJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hyper_parameter_tuning_jobs_request) -> [])
      ~input_serializer:(fun (request : list_hyper_parameter_tuning_jobs_request) ->
        Json_serializers.list_hyper_parameter_tuning_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListHyperParameterTuningJobs" ~service
      ~output_deserializer:Json_deserializers.list_hyper_parameter_tuning_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_hyper_parameter_tuning_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hyper_parameter_tuning_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListImages = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_images_request) -> [])
      ~input_serializer:(fun (request : list_images_request) ->
        Json_serializers.list_images_request_to_yojson request)
      ~shape_name:"SageMaker.ListImages" ~service
      ~output_deserializer:Json_deserializers.list_images_response_of_yojson ~error_deserializer

  let request context (request : list_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListImageVersions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_image_versions_request) -> [])
      ~input_serializer:(fun (request : list_image_versions_request) ->
        Json_serializers.list_image_versions_request_to_yojson request)
      ~shape_name:"SageMaker.ListImageVersions" ~service
      ~output_deserializer:Json_deserializers.list_image_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_image_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_image_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListInferenceComponents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inference_components_input) -> [])
      ~input_serializer:(fun (request : list_inference_components_input) ->
        Json_serializers.list_inference_components_input_to_yojson request)
      ~shape_name:"SageMaker.ListInferenceComponents" ~service
      ~output_deserializer:Json_deserializers.list_inference_components_output_of_yojson
      ~error_deserializer

  let request context (request : list_inference_components_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_components_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListInferenceExperiments = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inference_experiments_request) -> [])
      ~input_serializer:(fun (request : list_inference_experiments_request) ->
        Json_serializers.list_inference_experiments_request_to_yojson request)
      ~shape_name:"SageMaker.ListInferenceExperiments" ~service
      ~output_deserializer:Json_deserializers.list_inference_experiments_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_experiments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_experiments_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListInferenceRecommendationsJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inference_recommendations_jobs_request) -> [])
      ~input_serializer:(fun (request : list_inference_recommendations_jobs_request) ->
        Json_serializers.list_inference_recommendations_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListInferenceRecommendationsJobs" ~service
      ~output_deserializer:Json_deserializers.list_inference_recommendations_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_recommendations_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_recommendations_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListInferenceRecommendationsJobSteps = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_inference_recommendations_job_steps_request) -> [])
      ~input_serializer:(fun (request : list_inference_recommendations_job_steps_request) ->
        Json_serializers.list_inference_recommendations_job_steps_request_to_yojson request)
      ~shape_name:"SageMaker.ListInferenceRecommendationsJobSteps" ~service
      ~output_deserializer:
        Json_deserializers.list_inference_recommendations_job_steps_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_recommendations_job_steps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_recommendations_job_steps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_jobs_request) -> [])
      ~input_serializer:(fun (request : list_jobs_request) ->
        Json_serializers.list_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListJobs" ~service
      ~output_deserializer:Json_deserializers.list_jobs_response_of_yojson ~error_deserializer

  let request context (request : list_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListJobSchemaVersions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_job_schema_versions_request) -> [])
      ~input_serializer:(fun (request : list_job_schema_versions_request) ->
        Json_serializers.list_job_schema_versions_request_to_yojson request)
      ~shape_name:"SageMaker.ListJobSchemaVersions" ~service
      ~output_deserializer:Json_deserializers.list_job_schema_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_job_schema_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_job_schema_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLabelingJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_labeling_jobs_request) -> [])
      ~input_serializer:(fun (request : list_labeling_jobs_request) ->
        Json_serializers.list_labeling_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListLabelingJobs" ~service
      ~output_deserializer:Json_deserializers.list_labeling_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_labeling_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_labeling_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLabelingJobsForWorkteam = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_labeling_jobs_for_workteam_request) -> [])
      ~input_serializer:(fun (request : list_labeling_jobs_for_workteam_request) ->
        Json_serializers.list_labeling_jobs_for_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.ListLabelingJobsForWorkteam" ~service
      ~output_deserializer:Json_deserializers.list_labeling_jobs_for_workteam_response_of_yojson
      ~error_deserializer

  let request context (request : list_labeling_jobs_for_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_labeling_jobs_for_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLineageGroups = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_lineage_groups_request) -> [])
      ~input_serializer:(fun (request : list_lineage_groups_request) ->
        Json_serializers.list_lineage_groups_request_to_yojson request)
      ~shape_name:"SageMaker.ListLineageGroups" ~service
      ~output_deserializer:Json_deserializers.list_lineage_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_lineage_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_lineage_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMlflowApps = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mlflow_apps_request) -> [])
      ~input_serializer:(fun (request : list_mlflow_apps_request) ->
        Json_serializers.list_mlflow_apps_request_to_yojson request)
      ~shape_name:"SageMaker.ListMlflowApps" ~service
      ~output_deserializer:Json_deserializers.list_mlflow_apps_response_of_yojson
      ~error_deserializer

  let request context (request : list_mlflow_apps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mlflow_apps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMlflowTrackingServers = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_mlflow_tracking_servers_request) -> [])
      ~input_serializer:(fun (request : list_mlflow_tracking_servers_request) ->
        Json_serializers.list_mlflow_tracking_servers_request_to_yojson request)
      ~shape_name:"SageMaker.ListMlflowTrackingServers" ~service
      ~output_deserializer:Json_deserializers.list_mlflow_tracking_servers_response_of_yojson
      ~error_deserializer

  let request context (request : list_mlflow_tracking_servers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mlflow_tracking_servers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelBiasJobDefinitions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_bias_job_definitions_request) -> [])
      ~input_serializer:(fun (request : list_model_bias_job_definitions_request) ->
        Json_serializers.list_model_bias_job_definitions_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelBiasJobDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_model_bias_job_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_bias_job_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_bias_job_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelCardExportJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_card_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_model_card_export_jobs_request) ->
        Json_serializers.list_model_card_export_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelCardExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_model_card_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_card_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_card_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelCards = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_cards_request) -> [])
      ~input_serializer:(fun (request : list_model_cards_request) ->
        Json_serializers.list_model_cards_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelCards" ~service
      ~output_deserializer:Json_deserializers.list_model_cards_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_cards_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_cards_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelCardVersions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_card_versions_request) -> [])
      ~input_serializer:(fun (request : list_model_card_versions_request) ->
        Json_serializers.list_model_card_versions_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelCardVersions" ~service
      ~output_deserializer:Json_deserializers.list_model_card_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_card_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_card_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelExplainabilityJobDefinitions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_explainability_job_definitions_request) -> [])
      ~input_serializer:(fun (request : list_model_explainability_job_definitions_request) ->
        Json_serializers.list_model_explainability_job_definitions_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelExplainabilityJobDefinitions" ~service
      ~output_deserializer:
        Json_deserializers.list_model_explainability_job_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_explainability_job_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_explainability_job_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelMetadata = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_metadata_request) -> [])
      ~input_serializer:(fun (request : list_model_metadata_request) ->
        Json_serializers.list_model_metadata_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelMetadata" ~service
      ~output_deserializer:Json_deserializers.list_model_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelPackageGroups = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_package_groups_input) -> [])
      ~input_serializer:(fun (request : list_model_package_groups_input) ->
        Json_serializers.list_model_package_groups_input_to_yojson request)
      ~shape_name:"SageMaker.ListModelPackageGroups" ~service
      ~output_deserializer:Json_deserializers.list_model_package_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_model_package_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_package_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelPackages = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_packages_input) -> [])
      ~input_serializer:(fun (request : list_model_packages_input) ->
        Json_serializers.list_model_packages_input_to_yojson request)
      ~shape_name:"SageMaker.ListModelPackages" ~service
      ~output_deserializer:Json_deserializers.list_model_packages_output_of_yojson
      ~error_deserializer

  let request context (request : list_model_packages_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_packages_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelQualityJobDefinitions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_model_quality_job_definitions_request) -> [])
      ~input_serializer:(fun (request : list_model_quality_job_definitions_request) ->
        Json_serializers.list_model_quality_job_definitions_request_to_yojson request)
      ~shape_name:"SageMaker.ListModelQualityJobDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_model_quality_job_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_quality_job_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_quality_job_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModels = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_models_input) -> [])
      ~input_serializer:(fun (request : list_models_input) ->
        Json_serializers.list_models_input_to_yojson request)
      ~shape_name:"SageMaker.ListModels" ~service
      ~output_deserializer:Json_deserializers.list_models_output_of_yojson ~error_deserializer

  let request context (request : list_models_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_models_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListMonitoringAlertHistory = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_monitoring_alert_history_request) -> [])
      ~input_serializer:(fun (request : list_monitoring_alert_history_request) ->
        Json_serializers.list_monitoring_alert_history_request_to_yojson request)
      ~shape_name:"SageMaker.ListMonitoringAlertHistory" ~service
      ~output_deserializer:Json_deserializers.list_monitoring_alert_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_monitoring_alert_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitoring_alert_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMonitoringAlerts = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_monitoring_alerts_request) -> [])
      ~input_serializer:(fun (request : list_monitoring_alerts_request) ->
        Json_serializers.list_monitoring_alerts_request_to_yojson request)
      ~shape_name:"SageMaker.ListMonitoringAlerts" ~service
      ~output_deserializer:Json_deserializers.list_monitoring_alerts_response_of_yojson
      ~error_deserializer

  let request context (request : list_monitoring_alerts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitoring_alerts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMonitoringExecutions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_monitoring_executions_request) -> [])
      ~input_serializer:(fun (request : list_monitoring_executions_request) ->
        Json_serializers.list_monitoring_executions_request_to_yojson request)
      ~shape_name:"SageMaker.ListMonitoringExecutions" ~service
      ~output_deserializer:Json_deserializers.list_monitoring_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_monitoring_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitoring_executions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListMonitoringSchedules = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_monitoring_schedules_request) -> [])
      ~input_serializer:(fun (request : list_monitoring_schedules_request) ->
        Json_serializers.list_monitoring_schedules_request_to_yojson request)
      ~shape_name:"SageMaker.ListMonitoringSchedules" ~service
      ~output_deserializer:Json_deserializers.list_monitoring_schedules_response_of_yojson
      ~error_deserializer

  let request context (request : list_monitoring_schedules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitoring_schedules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListNotebookInstanceLifecycleConfigs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_notebook_instance_lifecycle_configs_input) -> [])
      ~input_serializer:(fun (request : list_notebook_instance_lifecycle_configs_input) ->
        Json_serializers.list_notebook_instance_lifecycle_configs_input_to_yojson request)
      ~shape_name:"SageMaker.ListNotebookInstanceLifecycleConfigs" ~service
      ~output_deserializer:
        Json_deserializers.list_notebook_instance_lifecycle_configs_output_of_yojson
      ~error_deserializer

  let request context (request : list_notebook_instance_lifecycle_configs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notebook_instance_lifecycle_configs_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListNotebookInstances = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_notebook_instances_input) -> [])
      ~input_serializer:(fun (request : list_notebook_instances_input) ->
        Json_serializers.list_notebook_instances_input_to_yojson request)
      ~shape_name:"SageMaker.ListNotebookInstances" ~service
      ~output_deserializer:Json_deserializers.list_notebook_instances_output_of_yojson
      ~error_deserializer

  let request context (request : list_notebook_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_notebook_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListOptimizationJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_optimization_jobs_request) -> [])
      ~input_serializer:(fun (request : list_optimization_jobs_request) ->
        Json_serializers.list_optimization_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListOptimizationJobs" ~service
      ~output_deserializer:Json_deserializers.list_optimization_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_optimization_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_optimization_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPartnerApps = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_partner_apps_request) -> [])
      ~input_serializer:(fun (request : list_partner_apps_request) ->
        Json_serializers.list_partner_apps_request_to_yojson request)
      ~shape_name:"SageMaker.ListPartnerApps" ~service
      ~output_deserializer:Json_deserializers.list_partner_apps_response_of_yojson
      ~error_deserializer

  let request context (request : list_partner_apps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_partner_apps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelineExecutions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipeline_executions_request) -> [])
      ~input_serializer:(fun (request : list_pipeline_executions_request) ->
        Json_serializers.list_pipeline_executions_request_to_yojson request)
      ~shape_name:"SageMaker.ListPipelineExecutions" ~service
      ~output_deserializer:Json_deserializers.list_pipeline_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_pipeline_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipeline_executions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelineExecutionSteps = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipeline_execution_steps_request) -> [])
      ~input_serializer:(fun (request : list_pipeline_execution_steps_request) ->
        Json_serializers.list_pipeline_execution_steps_request_to_yojson request)
      ~shape_name:"SageMaker.ListPipelineExecutionSteps" ~service
      ~output_deserializer:Json_deserializers.list_pipeline_execution_steps_response_of_yojson
      ~error_deserializer

  let request context (request : list_pipeline_execution_steps_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipeline_execution_steps_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelineParametersForExecution = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipeline_parameters_for_execution_request) -> [])
      ~input_serializer:(fun (request : list_pipeline_parameters_for_execution_request) ->
        Json_serializers.list_pipeline_parameters_for_execution_request_to_yojson request)
      ~shape_name:"SageMaker.ListPipelineParametersForExecution" ~service
      ~output_deserializer:
        Json_deserializers.list_pipeline_parameters_for_execution_response_of_yojson
      ~error_deserializer

  let request context (request : list_pipeline_parameters_for_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipeline_parameters_for_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelines = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipelines_request) -> [])
      ~input_serializer:(fun (request : list_pipelines_request) ->
        Json_serializers.list_pipelines_request_to_yojson request)
      ~shape_name:"SageMaker.ListPipelines" ~service
      ~output_deserializer:Json_deserializers.list_pipelines_response_of_yojson ~error_deserializer

  let request context (request : list_pipelines_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipelines_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPipelineVersions = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pipeline_versions_request) -> [])
      ~input_serializer:(fun (request : list_pipeline_versions_request) ->
        Json_serializers.list_pipeline_versions_request_to_yojson request)
      ~shape_name:"SageMaker.ListPipelineVersions" ~service
      ~output_deserializer:Json_deserializers.list_pipeline_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_pipeline_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pipeline_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListProcessingJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_processing_jobs_request) -> [])
      ~input_serializer:(fun (request : list_processing_jobs_request) ->
        Json_serializers.list_processing_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListProcessingJobs" ~service
      ~output_deserializer:Json_deserializers.list_processing_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_processing_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_processing_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListProjects = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_projects_input) -> [])
      ~input_serializer:(fun (request : list_projects_input) ->
        Json_serializers.list_projects_input_to_yojson request)
      ~shape_name:"SageMaker.ListProjects" ~service
      ~output_deserializer:Json_deserializers.list_projects_output_of_yojson ~error_deserializer

  let request context (request : list_projects_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_projects_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListResourceCatalogs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_catalogs_request) -> [])
      ~input_serializer:(fun (request : list_resource_catalogs_request) ->
        Json_serializers.list_resource_catalogs_request_to_yojson request)
      ~shape_name:"SageMaker.ListResourceCatalogs" ~service
      ~output_deserializer:Json_deserializers.list_resource_catalogs_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_catalogs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_catalogs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSpaces = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_spaces_request) -> [])
      ~input_serializer:(fun (request : list_spaces_request) ->
        Json_serializers.list_spaces_request_to_yojson request)
      ~shape_name:"SageMaker.ListSpaces" ~service
      ~output_deserializer:Json_deserializers.list_spaces_response_of_yojson ~error_deserializer

  let request context (request : list_spaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_spaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListStageDevices = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_stage_devices_request) -> [])
      ~input_serializer:(fun (request : list_stage_devices_request) ->
        Json_serializers.list_stage_devices_request_to_yojson request)
      ~shape_name:"SageMaker.ListStageDevices" ~service
      ~output_deserializer:Json_deserializers.list_stage_devices_response_of_yojson
      ~error_deserializer

  let request context (request : list_stage_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stage_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListStudioLifecycleConfigs = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_studio_lifecycle_configs_request) -> [])
      ~input_serializer:(fun (request : list_studio_lifecycle_configs_request) ->
        Json_serializers.list_studio_lifecycle_configs_request_to_yojson request)
      ~shape_name:"SageMaker.ListStudioLifecycleConfigs" ~service
      ~output_deserializer:Json_deserializers.list_studio_lifecycle_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_studio_lifecycle_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_studio_lifecycle_configs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSubscribedWorkteams = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_subscribed_workteams_request) -> [])
      ~input_serializer:(fun (request : list_subscribed_workteams_request) ->
        Json_serializers.list_subscribed_workteams_request_to_yojson request)
      ~shape_name:"SageMaker.ListSubscribedWorkteams" ~service
      ~output_deserializer:Json_deserializers.list_subscribed_workteams_response_of_yojson
      ~error_deserializer

  let request context (request : list_subscribed_workteams_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_subscribed_workteams_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTags = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_input) -> [])
      ~input_serializer:(fun (request : list_tags_input) ->
        Json_serializers.list_tags_input_to_yojson request)
      ~shape_name:"SageMaker.ListTags" ~service
      ~output_deserializer:Json_deserializers.list_tags_output_of_yojson ~error_deserializer

  let request context (request : list_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrainingJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_training_jobs_request) -> [])
      ~input_serializer:(fun (request : list_training_jobs_request) ->
        Json_serializers.list_training_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListTrainingJobs" ~service
      ~output_deserializer:Json_deserializers.list_training_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_training_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_training_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrainingJobsForHyperParameterTuningJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_training_jobs_for_hyper_parameter_tuning_job_request) -> [])
      ~input_serializer:(fun
          (request : list_training_jobs_for_hyper_parameter_tuning_job_request) ->
        Json_serializers.list_training_jobs_for_hyper_parameter_tuning_job_request_to_yojson request)
      ~shape_name:"SageMaker.ListTrainingJobsForHyperParameterTuningJob" ~service
      ~output_deserializer:
        Json_deserializers.list_training_jobs_for_hyper_parameter_tuning_job_response_of_yojson
      ~error_deserializer

  let request context (request : list_training_jobs_for_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_training_jobs_for_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrainingPlans = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_training_plans_request) -> [])
      ~input_serializer:(fun (request : list_training_plans_request) ->
        Json_serializers.list_training_plans_request_to_yojson request)
      ~shape_name:"SageMaker.ListTrainingPlans" ~service
      ~output_deserializer:Json_deserializers.list_training_plans_response_of_yojson
      ~error_deserializer

  let request context (request : list_training_plans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_training_plans_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTransformJobs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_transform_jobs_request) -> [])
      ~input_serializer:(fun (request : list_transform_jobs_request) ->
        Json_serializers.list_transform_jobs_request_to_yojson request)
      ~shape_name:"SageMaker.ListTransformJobs" ~service
      ~output_deserializer:Json_deserializers.list_transform_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_transform_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_transform_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrialComponents = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_trial_components_request) -> [])
      ~input_serializer:(fun (request : list_trial_components_request) ->
        Json_serializers.list_trial_components_request_to_yojson request)
      ~shape_name:"SageMaker.ListTrialComponents" ~service
      ~output_deserializer:Json_deserializers.list_trial_components_response_of_yojson
      ~error_deserializer

  let request context (request : list_trial_components_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_trial_components_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTrials = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_trials_request) -> [])
      ~input_serializer:(fun (request : list_trials_request) ->
        Json_serializers.list_trials_request_to_yojson request)
      ~shape_name:"SageMaker.ListTrials" ~service
      ~output_deserializer:Json_deserializers.list_trials_response_of_yojson ~error_deserializer

  let request context (request : list_trials_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_trials_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUltraServersByReservedCapacity = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ultra_servers_by_reserved_capacity_request) -> [])
      ~input_serializer:(fun (request : list_ultra_servers_by_reserved_capacity_request) ->
        Json_serializers.list_ultra_servers_by_reserved_capacity_request_to_yojson request)
      ~shape_name:"SageMaker.ListUltraServersByReservedCapacity" ~service
      ~output_deserializer:
        Json_deserializers.list_ultra_servers_by_reserved_capacity_response_of_yojson
      ~error_deserializer

  let request context (request : list_ultra_servers_by_reserved_capacity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ultra_servers_by_reserved_capacity_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUserProfiles = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_user_profiles_request) -> [])
      ~input_serializer:(fun (request : list_user_profiles_request) ->
        Json_serializers.list_user_profiles_request_to_yojson request)
      ~shape_name:"SageMaker.ListUserProfiles" ~service
      ~output_deserializer:Json_deserializers.list_user_profiles_response_of_yojson
      ~error_deserializer

  let request context (request : list_user_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_profiles_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkforces = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workforces_request) -> [])
      ~input_serializer:(fun (request : list_workforces_request) ->
        Json_serializers.list_workforces_request_to_yojson request)
      ~shape_name:"SageMaker.ListWorkforces" ~service
      ~output_deserializer:Json_deserializers.list_workforces_response_of_yojson ~error_deserializer

  let request context (request : list_workforces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workforces_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkteams = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workteams_request) -> [])
      ~input_serializer:(fun (request : list_workteams_request) ->
        Json_serializers.list_workteams_request_to_yojson request)
      ~shape_name:"SageMaker.ListWorkteams" ~service
      ~output_deserializer:Json_deserializers.list_workteams_response_of_yojson ~error_deserializer

  let request context (request : list_workteams_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workteams_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutModelPackageGroupPolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_model_package_group_policy_input) -> [])
      ~input_serializer:(fun (request : put_model_package_group_policy_input) ->
        Json_serializers.put_model_package_group_policy_input_to_yojson request)
      ~shape_name:"SageMaker.PutModelPackageGroupPolicy" ~service
      ~output_deserializer:Json_deserializers.put_model_package_group_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_model_package_group_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_model_package_group_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryLineage = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : query_lineage_request) -> [])
      ~input_serializer:(fun (request : query_lineage_request) ->
        Json_serializers.query_lineage_request_to_yojson request)
      ~shape_name:"SageMaker.QueryLineage" ~service
      ~output_deserializer:Json_deserializers.query_lineage_response_of_yojson ~error_deserializer

  let request context (request : query_lineage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_lineage_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDevices = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_devices_request) -> [])
      ~input_serializer:(fun (request : register_devices_request) ->
        Json_serializers.register_devices_request_to_yojson request)
      ~shape_name:"SageMaker.RegisterDevices" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module RenderUiTemplate = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : render_ui_template_request) -> [])
      ~input_serializer:(fun (request : render_ui_template_request) ->
        Json_serializers.render_ui_template_request_to_yojson request)
      ~shape_name:"SageMaker.RenderUiTemplate" ~service
      ~output_deserializer:Json_deserializers.render_ui_template_response_of_yojson
      ~error_deserializer

  let request context (request : render_ui_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : render_ui_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module RetryPipelineExecution = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retry_pipeline_execution_request) -> [])
      ~input_serializer:(fun (request : retry_pipeline_execution_request) ->
        Json_serializers.retry_pipeline_execution_request_to_yojson request)
      ~shape_name:"SageMaker.RetryPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.retry_pipeline_execution_response_of_yojson
      ~error_deserializer

  let request context (request : retry_pipeline_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retry_pipeline_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module Search = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_request) -> [])
      ~input_serializer:(fun (request : search_request) ->
        Json_serializers.search_request_to_yojson request)
      ~shape_name:"SageMaker.Search" ~service
      ~output_deserializer:Json_deserializers.search_response_of_yojson ~error_deserializer

  let request context (request : search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchTrainingPlanOfferings = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_training_plan_offerings_request) -> [])
      ~input_serializer:(fun (request : search_training_plan_offerings_request) ->
        Json_serializers.search_training_plan_offerings_request_to_yojson request)
      ~shape_name:"SageMaker.SearchTrainingPlanOfferings" ~service
      ~output_deserializer:Json_deserializers.search_training_plan_offerings_response_of_yojson
      ~error_deserializer

  let request context (request : search_training_plan_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_training_plan_offerings_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendPipelineExecutionStepFailure = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_pipeline_execution_step_failure_request) -> [])
      ~input_serializer:(fun (request : send_pipeline_execution_step_failure_request) ->
        Json_serializers.send_pipeline_execution_step_failure_request_to_yojson request)
      ~shape_name:"SageMaker.SendPipelineExecutionStepFailure" ~service
      ~output_deserializer:
        Json_deserializers.send_pipeline_execution_step_failure_response_of_yojson
      ~error_deserializer

  let request context (request : send_pipeline_execution_step_failure_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_pipeline_execution_step_failure_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendPipelineExecutionStepSuccess = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_pipeline_execution_step_success_request) -> [])
      ~input_serializer:(fun (request : send_pipeline_execution_step_success_request) ->
        Json_serializers.send_pipeline_execution_step_success_request_to_yojson request)
      ~shape_name:"SageMaker.SendPipelineExecutionStepSuccess" ~service
      ~output_deserializer:
        Json_deserializers.send_pipeline_execution_step_success_response_of_yojson
      ~error_deserializer

  let request context (request : send_pipeline_execution_step_success_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_pipeline_execution_step_success_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartClusterHealthCheck = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_cluster_health_check_request) -> [])
      ~input_serializer:(fun (request : start_cluster_health_check_request) ->
        Json_serializers.start_cluster_health_check_request_to_yojson request)
      ~shape_name:"SageMaker.StartClusterHealthCheck" ~service
      ~output_deserializer:Json_deserializers.start_cluster_health_check_response_of_yojson
      ~error_deserializer

  let request context (request : start_cluster_health_check_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_cluster_health_check_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEdgeDeploymentStage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_edge_deployment_stage_request) -> [])
      ~input_serializer:(fun (request : start_edge_deployment_stage_request) ->
        Json_serializers.start_edge_deployment_stage_request_to_yojson request)
      ~shape_name:"SageMaker.StartEdgeDeploymentStage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_edge_deployment_stage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_edge_deployment_stage_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartInferenceExperiment = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : start_inference_experiment_request) ->
        Json_serializers.start_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.StartInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.start_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : start_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMlflowTrackingServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : start_mlflow_tracking_server_request) ->
        Json_serializers.start_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.StartMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.start_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : start_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : start_monitoring_schedule_request) ->
        Json_serializers.start_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.StartMonitoringSchedule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartNotebookInstance = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : start_notebook_instance_input) ->
        Json_serializers.start_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.StartNotebookInstance" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartPipelineExecution = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_pipeline_execution_request) -> [])
      ~input_serializer:(fun (request : start_pipeline_execution_request) ->
        Json_serializers.start_pipeline_execution_request_to_yojson request)
      ~shape_name:"SageMaker.StartPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.start_pipeline_execution_response_of_yojson
      ~error_deserializer

  let request context (request : start_pipeline_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_pipeline_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSession = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_session_request) -> [])
      ~input_serializer:(fun (request : start_session_request) ->
        Json_serializers.start_session_request_to_yojson request)
      ~shape_name:"SageMaker.StartSession" ~service
      ~output_deserializer:Json_deserializers.start_session_response_of_yojson ~error_deserializer

  let request context (request : start_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAIBenchmarkJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_ai_benchmark_job_request) -> [])
      ~input_serializer:(fun (request : stop_ai_benchmark_job_request) ->
        Json_serializers.stop_ai_benchmark_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopAIBenchmarkJob" ~service
      ~output_deserializer:Json_deserializers.stop_ai_benchmark_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_ai_benchmark_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_ai_benchmark_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAIRecommendationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_ai_recommendation_job_request) -> [])
      ~input_serializer:(fun (request : stop_ai_recommendation_job_request) ->
        Json_serializers.stop_ai_recommendation_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopAIRecommendationJob" ~service
      ~output_deserializer:Json_deserializers.stop_ai_recommendation_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_ai_recommendation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_ai_recommendation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAutoMLJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_auto_ml_job_request) -> [])
      ~input_serializer:(fun (request : stop_auto_ml_job_request) ->
        Json_serializers.stop_auto_ml_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopAutoMLJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_auto_ml_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_auto_ml_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopCompilationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_compilation_job_request) -> [])
      ~input_serializer:(fun (request : stop_compilation_job_request) ->
        Json_serializers.stop_compilation_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopCompilationJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_compilation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_compilation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEdgeDeploymentStage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_edge_deployment_stage_request) -> [])
      ~input_serializer:(fun (request : stop_edge_deployment_stage_request) ->
        Json_serializers.stop_edge_deployment_stage_request_to_yojson request)
      ~shape_name:"SageMaker.StopEdgeDeploymentStage" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_edge_deployment_stage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_edge_deployment_stage_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEdgePackagingJob = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_edge_packaging_job_request) -> [])
      ~input_serializer:(fun (request : stop_edge_packaging_job_request) ->
        Json_serializers.stop_edge_packaging_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopEdgePackagingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_edge_packaging_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_edge_packaging_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopHyperParameterTuningJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_hyper_parameter_tuning_job_request) -> [])
      ~input_serializer:(fun (request : stop_hyper_parameter_tuning_job_request) ->
        Json_serializers.stop_hyper_parameter_tuning_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopHyperParameterTuningJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopInferenceExperiment = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : stop_inference_experiment_request) ->
        Json_serializers.stop_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.StopInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.stop_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : stop_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopInferenceRecommendationsJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_inference_recommendations_job_request) -> [])
      ~input_serializer:(fun (request : stop_inference_recommendations_job_request) ->
        Json_serializers.stop_inference_recommendations_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopInferenceRecommendationsJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_inference_recommendations_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_inference_recommendations_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_job_request) -> [])
      ~input_serializer:(fun (request : stop_job_request) ->
        Json_serializers.stop_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopJob" ~service
      ~output_deserializer:Json_deserializers.stop_job_response_of_yojson ~error_deserializer

  let request context (request : stop_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopLabelingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_labeling_job_request) -> [])
      ~input_serializer:(fun (request : stop_labeling_job_request) ->
        Json_serializers.stop_labeling_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopLabelingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_labeling_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_labeling_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopMlflowTrackingServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : stop_mlflow_tracking_server_request) ->
        Json_serializers.stop_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.StopMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.stop_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : stop_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : stop_monitoring_schedule_request) ->
        Json_serializers.stop_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.StopMonitoringSchedule" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopNotebookInstance = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : stop_notebook_instance_input) ->
        Json_serializers.stop_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.StopNotebookInstance" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopOptimizationJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_optimization_job_request) -> [])
      ~input_serializer:(fun (request : stop_optimization_job_request) ->
        Json_serializers.stop_optimization_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopOptimizationJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_optimization_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_optimization_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopPipelineExecution = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_pipeline_execution_request) -> [])
      ~input_serializer:(fun (request : stop_pipeline_execution_request) ->
        Json_serializers.stop_pipeline_execution_request_to_yojson request)
      ~shape_name:"SageMaker.StopPipelineExecution" ~service
      ~output_deserializer:Json_deserializers.stop_pipeline_execution_response_of_yojson
      ~error_deserializer

  let request context (request : stop_pipeline_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_pipeline_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopProcessingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_processing_job_request) -> [])
      ~input_serializer:(fun (request : stop_processing_job_request) ->
        Json_serializers.stop_processing_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopProcessingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_processing_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_processing_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTrainingJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_training_job_request) -> [])
      ~input_serializer:(fun (request : stop_training_job_request) ->
        Json_serializers.stop_training_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopTrainingJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_training_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_training_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTransformJob = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_transform_job_request) -> [])
      ~input_serializer:(fun (request : stop_transform_job_request) ->
        Json_serializers.stop_transform_job_request_to_yojson request)
      ~shape_name:"SageMaker.StopTransformJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_transform_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_transform_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAction = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_action_request) -> [])
      ~input_serializer:(fun (request : update_action_request) ->
        Json_serializers.update_action_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateAction" ~service
      ~output_deserializer:Json_deserializers.update_action_response_of_yojson ~error_deserializer

  let request context (request : update_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAppImageConfig = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_app_image_config_request) -> [])
      ~input_serializer:(fun (request : update_app_image_config_request) ->
        Json_serializers.update_app_image_config_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateAppImageConfig" ~service
      ~output_deserializer:Json_deserializers.update_app_image_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_app_image_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_app_image_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateArtifact = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_artifact_request) -> [])
      ~input_serializer:(fun (request : update_artifact_request) ->
        Json_serializers.update_artifact_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateArtifact" ~service
      ~output_deserializer:Json_deserializers.update_artifact_response_of_yojson ~error_deserializer

  let request context (request : update_artifact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_artifact_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCluster = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_request) -> [])
      ~input_serializer:(fun (request : update_cluster_request) ->
        Json_serializers.update_cluster_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateCluster" ~service
      ~output_deserializer:Json_deserializers.update_cluster_response_of_yojson ~error_deserializer

  let request context (request : update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateClusterSchedulerConfig = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_scheduler_config_request) -> [])
      ~input_serializer:(fun (request : update_cluster_scheduler_config_request) ->
        Json_serializers.update_cluster_scheduler_config_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateClusterSchedulerConfig" ~service
      ~output_deserializer:Json_deserializers.update_cluster_scheduler_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_scheduler_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateClusterSoftware = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_software_request) -> [])
      ~input_serializer:(fun (request : update_cluster_software_request) ->
        Json_serializers.update_cluster_software_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateClusterSoftware" ~service
      ~output_deserializer:Json_deserializers.update_cluster_software_response_of_yojson
      ~error_deserializer

  let request context (request : update_cluster_software_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_software_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCodeRepository = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_code_repository_input) -> [])
      ~input_serializer:(fun (request : update_code_repository_input) ->
        Json_serializers.update_code_repository_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateCodeRepository" ~service
      ~output_deserializer:Json_deserializers.update_code_repository_output_of_yojson
      ~error_deserializer

  let request context (request : update_code_repository_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_code_repository_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateComputeQuota = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_compute_quota_request) -> [])
      ~input_serializer:(fun (request : update_compute_quota_request) ->
        Json_serializers.update_compute_quota_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateComputeQuota" ~service
      ~output_deserializer:Json_deserializers.update_compute_quota_response_of_yojson
      ~error_deserializer

  let request context (request : update_compute_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_compute_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContext = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_context_request) -> [])
      ~input_serializer:(fun (request : update_context_request) ->
        Json_serializers.update_context_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateContext" ~service
      ~output_deserializer:Json_deserializers.update_context_response_of_yojson ~error_deserializer

  let request context (request : update_context_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_context_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDeviceFleet = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_device_fleet_request) -> [])
      ~input_serializer:(fun (request : update_device_fleet_request) ->
        Json_serializers.update_device_fleet_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateDeviceFleet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_device_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_device_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDevices = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_devices_request) -> [])
      ~input_serializer:(fun (request : update_devices_request) ->
        Json_serializers.update_devices_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateDevices" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_devices_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDomain = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_domain_request) -> [])
      ~input_serializer:(fun (request : update_domain_request) ->
        Json_serializers.update_domain_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateDomain" ~service
      ~output_deserializer:Json_deserializers.update_domain_response_of_yojson ~error_deserializer

  let request context (request : update_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpoint = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_endpoint_input) -> [])
      ~input_serializer:(fun (request : update_endpoint_input) ->
        Json_serializers.update_endpoint_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_endpoint_output_of_yojson ~error_deserializer

  let request context (request : update_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpointWeightsAndCapacities = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_endpoint_weights_and_capacities_input) -> [])
      ~input_serializer:(fun (request : update_endpoint_weights_and_capacities_input) ->
        Json_serializers.update_endpoint_weights_and_capacities_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateEndpointWeightsAndCapacities" ~service
      ~output_deserializer:
        Json_deserializers.update_endpoint_weights_and_capacities_output_of_yojson
      ~error_deserializer

  let request context (request : update_endpoint_weights_and_capacities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_weights_and_capacities_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateExperiment = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_experiment_request) -> [])
      ~input_serializer:(fun (request : update_experiment_request) ->
        Json_serializers.update_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateExperiment" ~service
      ~output_deserializer:Json_deserializers.update_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : update_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFeatureGroup = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_feature_group_request) -> [])
      ~input_serializer:(fun (request : update_feature_group_request) ->
        Json_serializers.update_feature_group_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateFeatureGroup" ~service
      ~output_deserializer:Json_deserializers.update_feature_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_feature_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_feature_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFeatureMetadata = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_feature_metadata_request) -> [])
      ~input_serializer:(fun (request : update_feature_metadata_request) ->
        Json_serializers.update_feature_metadata_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateFeatureMetadata" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_feature_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_feature_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHub = struct
  let error_to_string = function
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hub_request) -> [])
      ~input_serializer:(fun (request : update_hub_request) ->
        Json_serializers.update_hub_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateHub" ~service
      ~output_deserializer:Json_deserializers.update_hub_response_of_yojson ~error_deserializer

  let request context (request : update_hub_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hub_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHubContent = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hub_content_request) -> [])
      ~input_serializer:(fun (request : update_hub_content_request) ->
        Json_serializers.update_hub_content_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateHubContent" ~service
      ~output_deserializer:Json_deserializers.update_hub_content_response_of_yojson
      ~error_deserializer

  let request context (request : update_hub_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hub_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHubContentReference = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hub_content_reference_request) -> [])
      ~input_serializer:(fun (request : update_hub_content_reference_request) ->
        Json_serializers.update_hub_content_reference_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateHubContentReference" ~service
      ~output_deserializer:Json_deserializers.update_hub_content_reference_response_of_yojson
      ~error_deserializer

  let request context (request : update_hub_content_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hub_content_reference_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateImage = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_image_request) -> [])
      ~input_serializer:(fun (request : update_image_request) ->
        Json_serializers.update_image_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateImage" ~service
      ~output_deserializer:Json_deserializers.update_image_response_of_yojson ~error_deserializer

  let request context (request : update_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateImageVersion = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_image_version_request) -> [])
      ~input_serializer:(fun (request : update_image_version_request) ->
        Json_serializers.update_image_version_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateImageVersion" ~service
      ~output_deserializer:Json_deserializers.update_image_version_response_of_yojson
      ~error_deserializer

  let request context (request : update_image_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_image_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInferenceComponent = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_inference_component_input) -> [])
      ~input_serializer:(fun (request : update_inference_component_input) ->
        Json_serializers.update_inference_component_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateInferenceComponent" ~service
      ~output_deserializer:Json_deserializers.update_inference_component_output_of_yojson
      ~error_deserializer

  let request context (request : update_inference_component_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_inference_component_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInferenceComponentRuntimeConfig = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_inference_component_runtime_config_input) -> [])
      ~input_serializer:(fun (request : update_inference_component_runtime_config_input) ->
        Json_serializers.update_inference_component_runtime_config_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateInferenceComponentRuntimeConfig" ~service
      ~output_deserializer:
        Json_deserializers.update_inference_component_runtime_config_output_of_yojson
      ~error_deserializer

  let request context (request : update_inference_component_runtime_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_inference_component_runtime_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInferenceExperiment = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_inference_experiment_request) -> [])
      ~input_serializer:(fun (request : update_inference_experiment_request) ->
        Json_serializers.update_inference_experiment_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateInferenceExperiment" ~service
      ~output_deserializer:Json_deserializers.update_inference_experiment_response_of_yojson
      ~error_deserializer

  let request context (request : update_inference_experiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_inference_experiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMlflowApp = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_mlflow_app_request) -> [])
      ~input_serializer:(fun (request : update_mlflow_app_request) ->
        Json_serializers.update_mlflow_app_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateMlflowApp" ~service
      ~output_deserializer:Json_deserializers.update_mlflow_app_response_of_yojson
      ~error_deserializer

  let request context (request : update_mlflow_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_mlflow_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMlflowTrackingServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_mlflow_tracking_server_request) -> [])
      ~input_serializer:(fun (request : update_mlflow_tracking_server_request) ->
        Json_serializers.update_mlflow_tracking_server_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateMlflowTrackingServer" ~service
      ~output_deserializer:Json_deserializers.update_mlflow_tracking_server_response_of_yojson
      ~error_deserializer

  let request context (request : update_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_mlflow_tracking_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModelCard = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_model_card_request) -> [])
      ~input_serializer:(fun (request : update_model_card_request) ->
        Json_serializers.update_model_card_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateModelCard" ~service
      ~output_deserializer:Json_deserializers.update_model_card_response_of_yojson
      ~error_deserializer

  let request context (request : update_model_card_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_card_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModelPackage = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_model_package_input) -> [])
      ~input_serializer:(fun (request : update_model_package_input) ->
        Json_serializers.update_model_package_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateModelPackage" ~service
      ~output_deserializer:Json_deserializers.update_model_package_output_of_yojson
      ~error_deserializer

  let request context (request : update_model_package_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_package_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMonitoringAlert = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_monitoring_alert_request) -> [])
      ~input_serializer:(fun (request : update_monitoring_alert_request) ->
        Json_serializers.update_monitoring_alert_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateMonitoringAlert" ~service
      ~output_deserializer:Json_deserializers.update_monitoring_alert_response_of_yojson
      ~error_deserializer

  let request context (request : update_monitoring_alert_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_monitoring_alert_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMonitoringSchedule = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_monitoring_schedule_request) -> [])
      ~input_serializer:(fun (request : update_monitoring_schedule_request) ->
        Json_serializers.update_monitoring_schedule_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateMonitoringSchedule" ~service
      ~output_deserializer:Json_deserializers.update_monitoring_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : update_monitoring_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_monitoring_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotebookInstance = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notebook_instance_input) -> [])
      ~input_serializer:(fun (request : update_notebook_instance_input) ->
        Json_serializers.update_notebook_instance_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateNotebookInstance" ~service
      ~output_deserializer:Json_deserializers.update_notebook_instance_output_of_yojson
      ~error_deserializer

  let request context (request : update_notebook_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notebook_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotebookInstanceLifecycleConfig = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notebook_instance_lifecycle_config_input) -> [])
      ~input_serializer:(fun (request : update_notebook_instance_lifecycle_config_input) ->
        Json_serializers.update_notebook_instance_lifecycle_config_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateNotebookInstanceLifecycleConfig" ~service
      ~output_deserializer:
        Json_deserializers.update_notebook_instance_lifecycle_config_output_of_yojson
      ~error_deserializer

  let request context (request : update_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notebook_instance_lifecycle_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePartnerApp = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_partner_app_request) -> [])
      ~input_serializer:(fun (request : update_partner_app_request) ->
        Json_serializers.update_partner_app_request_to_yojson request)
      ~shape_name:"SageMaker.UpdatePartnerApp" ~service
      ~output_deserializer:Json_deserializers.update_partner_app_response_of_yojson
      ~error_deserializer

  let request context (request : update_partner_app_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_partner_app_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePipeline = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_pipeline_request) -> [])
      ~input_serializer:(fun (request : update_pipeline_request) ->
        Json_serializers.update_pipeline_request_to_yojson request)
      ~shape_name:"SageMaker.UpdatePipeline" ~service
      ~output_deserializer:Json_deserializers.update_pipeline_response_of_yojson ~error_deserializer

  let request context (request : update_pipeline_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pipeline_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePipelineExecution = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_pipeline_execution_request) -> [])
      ~input_serializer:(fun (request : update_pipeline_execution_request) ->
        Json_serializers.update_pipeline_execution_request_to_yojson request)
      ~shape_name:"SageMaker.UpdatePipelineExecution" ~service
      ~output_deserializer:Json_deserializers.update_pipeline_execution_response_of_yojson
      ~error_deserializer

  let request context (request : update_pipeline_execution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pipeline_execution_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePipelineVersion = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_pipeline_version_request) -> [])
      ~input_serializer:(fun (request : update_pipeline_version_request) ->
        Json_serializers.update_pipeline_version_request_to_yojson request)
      ~shape_name:"SageMaker.UpdatePipelineVersion" ~service
      ~output_deserializer:Json_deserializers.update_pipeline_version_response_of_yojson
      ~error_deserializer

  let request context (request : update_pipeline_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pipeline_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProject = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_project_input) -> [])
      ~input_serializer:(fun (request : update_project_input) ->
        Json_serializers.update_project_input_to_yojson request)
      ~shape_name:"SageMaker.UpdateProject" ~service
      ~output_deserializer:Json_deserializers.update_project_output_of_yojson ~error_deserializer

  let request context (request : update_project_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_project_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSpace = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_space_request) -> [])
      ~input_serializer:(fun (request : update_space_request) ->
        Json_serializers.update_space_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateSpace" ~service
      ~output_deserializer:Json_deserializers.update_space_response_of_yojson ~error_deserializer

  let request context (request : update_space_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_space_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrainingJob = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_training_job_request) -> [])
      ~input_serializer:(fun (request : update_training_job_request) ->
        Json_serializers.update_training_job_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateTrainingJob" ~service
      ~output_deserializer:Json_deserializers.update_training_job_response_of_yojson
      ~error_deserializer

  let request context (request : update_training_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_training_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrial = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trial_request) -> [])
      ~input_serializer:(fun (request : update_trial_request) ->
        Json_serializers.update_trial_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateTrial" ~service
      ~output_deserializer:Json_deserializers.update_trial_response_of_yojson ~error_deserializer

  let request context (request : update_trial_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trial_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrialComponent = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trial_component_request) -> [])
      ~input_serializer:(fun (request : update_trial_component_request) ->
        Json_serializers.update_trial_component_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateTrialComponent" ~service
      ~output_deserializer:Json_deserializers.update_trial_component_response_of_yojson
      ~error_deserializer

  let request context (request : update_trial_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trial_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserProfile = struct
  let error_to_string = function
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_profile_request) -> [])
      ~input_serializer:(fun (request : update_user_profile_request) ->
        Json_serializers.update_user_profile_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateUserProfile" ~service
      ~output_deserializer:Json_deserializers.update_user_profile_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkforce = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workforce_request) -> [])
      ~input_serializer:(fun (request : update_workforce_request) ->
        Json_serializers.update_workforce_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateWorkforce" ~service
      ~output_deserializer:Json_deserializers.update_workforce_response_of_yojson
      ~error_deserializer

  let request context (request : update_workforce_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workforce_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkteam = struct
  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workteam_request) -> [])
      ~input_serializer:(fun (request : update_workteam_request) ->
        Json_serializers.update_workteam_request_to_yojson request)
      ~shape_name:"SageMaker.UpdateWorkteam" ~service
      ~output_deserializer:Json_deserializers.update_workteam_response_of_yojson ~error_deserializer

  let request context (request : update_workteam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workteam_request) =
    Smaws_Lib.Direct.call context operation request
end
