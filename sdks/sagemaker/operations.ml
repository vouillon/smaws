open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found
    | `ResourceInUse of resource_in_use
    | `ConflictException of conflict_exception ]

  let error_to_string = function
    | `ResourceLimitExceeded _ -> "com.amazonaws.sagemaker#ResourceLimitExceeded"
    | `ResourceNotFound _ -> "com.amazonaws.sagemaker#ResourceNotFound"
    | `ResourceInUse _ -> "com.amazonaws.sagemaker#ResourceInUse"
    | `ConflictException _ -> "com.amazonaws.sagemaker#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ResourceNotFound" ->
          `ResourceNotFound (Json_deserializers.resource_not_found_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : create_hub_content_presigned_urls_request)
          (output : create_hub_content_presigned_urls_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : create_hub_content_presigned_urls_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : create_hub_content_presigned_urls_response) =
    match Some output.authorized_url_configs with Some items -> items | None -> []
end

module CreateHubContentReference = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_training_plan_extension_history_request)
          (output : describe_training_plan_extension_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_training_plan_extension_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_training_plan_extension_history_response) =
    match Some output.training_plan_extensions with Some items -> items | None -> []
end

module DescribeTransformJob = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_actions_request) (output : list_actions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_actions_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_actions_response) =
    match output.action_summaries with Some items -> items | None -> []
end

module ListAIBenchmarkJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ai_benchmark_jobs_request) (output : list_ai_benchmark_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ai_benchmark_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ai_benchmark_jobs_response) =
    match Some output.ai_benchmark_jobs with Some items -> items | None -> []
end

module ListAIRecommendationJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ai_recommendation_jobs_request)
          (output : list_ai_recommendation_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ai_recommendation_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ai_recommendation_jobs_response) =
    match Some output.ai_recommendation_jobs with Some items -> items | None -> []
end

module ListAIWorkloadConfigs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ai_workload_configs_request)
          (output : list_ai_workload_configs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ai_workload_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ai_workload_configs_response) =
    match Some output.ai_workload_configs with Some items -> items | None -> []
end

module ListAlgorithms = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_algorithms_input) (output : list_algorithms_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_algorithms_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_algorithms_output) =
    match Some output.algorithm_summary_list with Some items -> items | None -> []
end

module ListAliases = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aliases_request) (output : list_aliases_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aliases_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aliases_response) =
    match output.sage_maker_image_version_aliases with Some items -> items | None -> []
end

module ListAppImageConfigs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_app_image_configs_request) (output : list_app_image_configs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_app_image_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_app_image_configs_response) =
    match output.app_image_configs with Some items -> items | None -> []
end

module ListApps = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_apps_request) (output : list_apps_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_apps_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_apps_response) =
    match output.apps with Some items -> items | None -> []
end

module ListArtifacts = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_artifacts_request) (output : list_artifacts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_artifacts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_artifacts_response) =
    match output.artifact_summaries with Some items -> items | None -> []
end

module ListAssociations = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_associations_request) (output : list_associations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_associations_response) =
    match output.association_summaries with Some items -> items | None -> []
end

module ListAutoMLJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_auto_ml_jobs_request) (output : list_auto_ml_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_auto_ml_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_auto_ml_jobs_response) =
    match Some output.auto_ml_job_summaries with Some items -> items | None -> []
end

module ListCandidatesForAutoMLJob = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_candidates_for_auto_ml_job_request)
          (output : list_candidates_for_auto_ml_job_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_candidates_for_auto_ml_job_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_candidates_for_auto_ml_job_response) =
    match Some output.candidates with Some items -> items | None -> []
end

module ListClusterEvents = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cluster_events_request) (output : list_cluster_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cluster_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cluster_events_response) =
    match output.events with Some items -> items | None -> []
end

module ListClusterNodes = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cluster_nodes_request) (output : list_cluster_nodes_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cluster_nodes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cluster_nodes_response) =
    match Some output.cluster_node_summaries with Some items -> items | None -> []
end

module ListClusters = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_clusters_request) (output : list_clusters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_clusters_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_clusters_response) =
    match Some output.cluster_summaries with Some items -> items | None -> []
end

module ListClusterSchedulerConfigs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cluster_scheduler_configs_request)
          (output : list_cluster_scheduler_configs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cluster_scheduler_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cluster_scheduler_configs_response) =
    match output.cluster_scheduler_config_summaries with Some items -> items | None -> []
end

module ListCodeRepositories = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_code_repositories_input) (output : list_code_repositories_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_code_repositories_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_code_repositories_output) =
    match Some output.code_repository_summary_list with Some items -> items | None -> []
end

module ListCompilationJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compilation_jobs_request) (output : list_compilation_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compilation_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compilation_jobs_response) =
    match Some output.compilation_job_summaries with Some items -> items | None -> []
end

module ListComputeQuotas = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compute_quotas_request) (output : list_compute_quotas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compute_quotas_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compute_quotas_response) =
    match output.compute_quota_summaries with Some items -> items | None -> []
end

module ListContexts = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_contexts_request) (output : list_contexts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_contexts_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_contexts_response) =
    match output.context_summaries with Some items -> items | None -> []
end

module ListDataQualityJobDefinitions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_quality_job_definitions_request)
          (output : list_data_quality_job_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_quality_job_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_data_quality_job_definitions_response) =
    match Some output.job_definition_summaries with Some items -> items | None -> []
end

module ListDeviceFleets = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_device_fleets_request) (output : list_device_fleets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_device_fleets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_device_fleets_response) =
    match Some output.device_fleet_summaries with Some items -> items | None -> []
end

module ListDevices = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_devices_request) (output : list_devices_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_devices_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_devices_response) =
    match Some output.device_summaries with Some items -> items | None -> []
end

module ListDomains = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_domains_request) (output : list_domains_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_domains_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_domains_response) =
    match output.domains with Some items -> items | None -> []
end

module ListEdgeDeploymentPlans = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_edge_deployment_plans_request)
          (output : list_edge_deployment_plans_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_edge_deployment_plans_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_edge_deployment_plans_response) =
    match Some output.edge_deployment_plan_summaries with Some items -> items | None -> []
end

module ListEdgePackagingJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_edge_packaging_jobs_request)
          (output : list_edge_packaging_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_edge_packaging_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_edge_packaging_jobs_response) =
    match Some output.edge_packaging_job_summaries with Some items -> items | None -> []
end

module ListEndpointConfigs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoint_configs_input) (output : list_endpoint_configs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoint_configs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoint_configs_output) =
    match Some output.endpoint_configs with Some items -> items | None -> []
end

module ListEndpoints = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoints_input) (output : list_endpoints_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoints_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoints_output) =
    match Some output.endpoints with Some items -> items | None -> []
end

module ListExperiments = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_experiments_request) (output : list_experiments_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_experiments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_experiments_response) =
    match output.experiment_summaries with Some items -> items | None -> []
end

module ListFeatureGroups = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_feature_groups_request) (output : list_feature_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_feature_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_feature_groups_response) =
    match Some output.feature_group_summaries with Some items -> items | None -> []
end

module ListFlowDefinitions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flow_definitions_request) (output : list_flow_definitions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flow_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_flow_definitions_response) =
    match Some output.flow_definition_summaries with Some items -> items | None -> []
end

module ListHubContents = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_human_task_uis_request) (output : list_human_task_uis_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_human_task_uis_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_human_task_uis_response) =
    match Some output.human_task_ui_summaries with Some items -> items | None -> []
end

module ListHyperParameterTuningJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_hyper_parameter_tuning_jobs_request)
          (output : list_hyper_parameter_tuning_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_hyper_parameter_tuning_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_hyper_parameter_tuning_jobs_response) =
    match Some output.hyper_parameter_tuning_job_summaries with Some items -> items | None -> []
end

module ListImages = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_images_request) (output : list_images_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_images_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_images_response) =
    match output.images with Some items -> items | None -> []
end

module ListImageVersions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_image_versions_request) (output : list_image_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_image_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_image_versions_response) =
    match output.image_versions with Some items -> items | None -> []
end

module ListInferenceComponents = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_components_input)
          (output : list_inference_components_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_components_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_inference_components_output) =
    match Some output.inference_components with Some items -> items | None -> []
end

module ListInferenceExperiments = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_experiments_request)
          (output : list_inference_experiments_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_experiments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_inference_experiments_response) =
    match output.inference_experiments with Some items -> items | None -> []
end

module ListInferenceRecommendationsJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_recommendations_jobs_request)
          (output : list_inference_recommendations_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_recommendations_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_inference_recommendations_jobs_response) =
    match Some output.inference_recommendations_jobs with Some items -> items | None -> []
end

module ListInferenceRecommendationsJobSteps = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_recommendations_job_steps_request)
          (output : list_inference_recommendations_job_steps_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_recommendations_job_steps_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_inference_recommendations_job_steps_response) =
    match output.steps with Some items -> items | None -> []
end

module ListJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_jobs_request) (output : list_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_jobs_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_jobs_response) =
    match Some output.job_summaries with Some items -> items | None -> []
end

module ListJobSchemaVersions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_job_schema_versions_request)
          (output : list_job_schema_versions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_job_schema_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_job_schema_versions_response) =
    match Some output.job_config_schemas with Some items -> items | None -> []
end

module ListLabelingJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_labeling_jobs_request) (output : list_labeling_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_labeling_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_labeling_jobs_response) =
    match output.labeling_job_summary_list with Some items -> items | None -> []
end

module ListLabelingJobsForWorkteam = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_labeling_jobs_for_workteam_request)
          (output : list_labeling_jobs_for_workteam_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_labeling_jobs_for_workteam_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_labeling_jobs_for_workteam_response) =
    match Some output.labeling_job_summary_list with Some items -> items | None -> []
end

module ListLineageGroups = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_lineage_groups_request) (output : list_lineage_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_lineage_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_lineage_groups_response) =
    match output.lineage_group_summaries with Some items -> items | None -> []
end

module ListMlflowApps = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mlflow_apps_request) (output : list_mlflow_apps_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mlflow_apps_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_mlflow_apps_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListMlflowTrackingServers = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mlflow_tracking_servers_request)
          (output : list_mlflow_tracking_servers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_mlflow_tracking_servers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_mlflow_tracking_servers_response) =
    match output.tracking_server_summaries with Some items -> items | None -> []
end

module ListModelBiasJobDefinitions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_bias_job_definitions_request)
          (output : list_model_bias_job_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_bias_job_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_bias_job_definitions_response) =
    match Some output.job_definition_summaries with Some items -> items | None -> []
end

module ListModelCardExportJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_card_export_jobs_request)
          (output : list_model_card_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_card_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_card_export_jobs_response) =
    match Some output.model_card_export_job_summaries with Some items -> items | None -> []
end

module ListModelCards = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_cards_request) (output : list_model_cards_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_cards_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_cards_response) =
    match Some output.model_card_summaries with Some items -> items | None -> []
end

module ListModelCardVersions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_card_versions_request)
          (output : list_model_card_versions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_card_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_card_versions_response) =
    match Some output.model_card_version_summary_list with Some items -> items | None -> []
end

module ListModelExplainabilityJobDefinitions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_explainability_job_definitions_request)
          (output : list_model_explainability_job_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_explainability_job_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_explainability_job_definitions_response) =
    match Some output.job_definition_summaries with Some items -> items | None -> []
end

module ListModelMetadata = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_metadata_request) (output : list_model_metadata_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_metadata_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_metadata_response) =
    match Some output.model_metadata_summaries with Some items -> items | None -> []
end

module ListModelPackageGroups = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_package_groups_input)
          (output : list_model_package_groups_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_package_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_package_groups_output) =
    match Some output.model_package_group_summary_list with Some items -> items | None -> []
end

module ListModelPackages = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_packages_input) (output : list_model_packages_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_packages_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_packages_output) =
    match Some output.model_package_summary_list with Some items -> items | None -> []
end

module ListModelQualityJobDefinitions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_quality_job_definitions_request)
          (output : list_model_quality_job_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_quality_job_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_quality_job_definitions_response) =
    match Some output.job_definition_summaries with Some items -> items | None -> []
end

module ListModels = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_models_input) (output : list_models_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_models_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_models_output) =
    match Some output.models with Some items -> items | None -> []
end

module ListMonitoringAlertHistory = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitoring_alert_history_request)
          (output : list_monitoring_alert_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitoring_alert_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitoring_alert_history_response) =
    match output.monitoring_alert_history with Some items -> items | None -> []
end

module ListMonitoringAlerts = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitoring_alerts_request) (output : list_monitoring_alerts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitoring_alerts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitoring_alerts_response) =
    match output.monitoring_alert_summaries with Some items -> items | None -> []
end

module ListMonitoringExecutions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitoring_executions_request)
          (output : list_monitoring_executions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitoring_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitoring_executions_response) =
    match Some output.monitoring_execution_summaries with Some items -> items | None -> []
end

module ListMonitoringSchedules = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitoring_schedules_request)
          (output : list_monitoring_schedules_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitoring_schedules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitoring_schedules_response) =
    match Some output.monitoring_schedule_summaries with Some items -> items | None -> []
end

module ListNotebookInstanceLifecycleConfigs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_notebook_instance_lifecycle_configs_input)
          (output : list_notebook_instance_lifecycle_configs_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_notebook_instance_lifecycle_configs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_notebook_instance_lifecycle_configs_output) =
    match output.notebook_instance_lifecycle_configs with Some items -> items | None -> []
end

module ListNotebookInstances = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_notebook_instances_input) (output : list_notebook_instances_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_notebook_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_notebook_instances_output) =
    match output.notebook_instances with Some items -> items | None -> []
end

module ListOptimizationJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_optimization_jobs_request) (output : list_optimization_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_optimization_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_optimization_jobs_response) =
    match Some output.optimization_job_summaries with Some items -> items | None -> []
end

module ListPartnerApps = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_partner_apps_request) (output : list_partner_apps_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_partner_apps_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_partner_apps_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListPipelineExecutions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipeline_executions_request)
          (output : list_pipeline_executions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipeline_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipeline_executions_response) =
    match output.pipeline_execution_summaries with Some items -> items | None -> []
end

module ListPipelineExecutionSteps = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipeline_execution_steps_request)
          (output : list_pipeline_execution_steps_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipeline_execution_steps_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipeline_execution_steps_response) =
    match output.pipeline_execution_steps with Some items -> items | None -> []
end

module ListPipelineParametersForExecution = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipeline_parameters_for_execution_request)
          (output : list_pipeline_parameters_for_execution_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipeline_parameters_for_execution_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipeline_parameters_for_execution_response) =
    match output.pipeline_parameters with Some items -> items | None -> []
end

module ListPipelines = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipelines_request) (output : list_pipelines_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipelines_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipelines_response) =
    match output.pipeline_summaries with Some items -> items | None -> []
end

module ListPipelineVersions = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pipeline_versions_request) (output : list_pipeline_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pipeline_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pipeline_versions_response) =
    match output.pipeline_version_summaries with Some items -> items | None -> []
end

module ListProcessingJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_processing_jobs_request) (output : list_processing_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_processing_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_processing_jobs_response) =
    match Some output.processing_job_summaries with Some items -> items | None -> []
end

module ListProjects = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
end

module ListResourceCatalogs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_catalogs_request) (output : list_resource_catalogs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_catalogs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_catalogs_response) =
    match output.resource_catalogs with Some items -> items | None -> []
end

module ListSpaces = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_spaces_request) (output : list_spaces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_spaces_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_spaces_response) =
    match output.spaces with Some items -> items | None -> []
end

module ListStageDevices = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stage_devices_request) (output : list_stage_devices_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stage_devices_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stage_devices_response) =
    match Some output.device_deployment_summaries with Some items -> items | None -> []
end

module ListStudioLifecycleConfigs = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_studio_lifecycle_configs_request)
          (output : list_studio_lifecycle_configs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_studio_lifecycle_configs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_studio_lifecycle_configs_response) =
    match output.studio_lifecycle_configs with Some items -> items | None -> []
end

module ListSubscribedWorkteams = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_subscribed_workteams_request)
          (output : list_subscribed_workteams_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_subscribed_workteams_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_subscribed_workteams_response) =
    match Some output.subscribed_workteams with Some items -> items | None -> []
end

module ListTags = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_input) (output : list_tags_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_input) = Smaws_Lib.Direct.pages context paginator input
  let items (output : list_tags_output) = match output.tags with Some items -> items | None -> []
end

module ListTrainingJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_training_jobs_request) (output : list_training_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_training_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_training_jobs_response) =
    match Some output.training_job_summaries with Some items -> items | None -> []
end

module ListTrainingJobsForHyperParameterTuningJob = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_training_jobs_for_hyper_parameter_tuning_job_request)
          (output : list_training_jobs_for_hyper_parameter_tuning_job_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_training_jobs_for_hyper_parameter_tuning_job_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_training_jobs_for_hyper_parameter_tuning_job_response) =
    match Some output.training_job_summaries with Some items -> items | None -> []
end

module ListTrainingPlans = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_training_plans_request) (output : list_training_plans_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_training_plans_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_training_plans_response) =
    match Some output.training_plan_summaries with Some items -> items | None -> []
end

module ListTransformJobs = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_transform_jobs_request) (output : list_transform_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_transform_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_transform_jobs_response) =
    match Some output.transform_job_summaries with Some items -> items | None -> []
end

module ListTrialComponents = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_trial_components_request) (output : list_trial_components_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_trial_components_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_trial_components_response) =
    match output.trial_component_summaries with Some items -> items | None -> []
end

module ListTrials = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_trials_request) (output : list_trials_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_trials_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_trials_response) =
    match output.trial_summaries with Some items -> items | None -> []
end

module ListUltraServersByReservedCapacity = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ultra_servers_by_reserved_capacity_request)
          (output : list_ultra_servers_by_reserved_capacity_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ultra_servers_by_reserved_capacity_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ultra_servers_by_reserved_capacity_response) =
    match Some output.ultra_servers with Some items -> items | None -> []
end

module ListUserProfiles = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_user_profiles_request) (output : list_user_profiles_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_user_profiles_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_user_profiles_response) =
    match output.user_profiles with Some items -> items | None -> []
end

module ListWorkforces = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workforces_request) (output : list_workforces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workforces_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workforces_response) =
    match Some output.workforces with Some items -> items | None -> []
end

module ListWorkteams = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workteams_request) (output : list_workteams_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workteams_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workteams_response) =
    match Some output.workteams with Some items -> items | None -> []
end

module PutModelPackageGroupPolicy = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : query_lineage_request) (output : query_lineage_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : query_lineage_request) = Smaws_Lib.Direct.pages context paginator input
end

module RegisterDevices = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_request) (output : search_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : search_response) =
    match output.results with Some items -> items | None -> []
end

module SearchTrainingPlanOfferings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceInUse of resource_in_use ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceInUse of resource_in_use
    | `ResourceLimitExceeded of resource_limit_exceeded
    | `ResourceNotFound of resource_not_found ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `ConflictException of conflict_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `ResourceLimitExceeded of resource_limit_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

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

module Waiters = struct
  let rec jmespath_of_describe_endpoint_output (x : describe_endpoint_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MetricsConfig"
          (fun v -> jmespath_of_metrics_config v)
          x.metrics_config;
        Smaws_Lib.Waiter.Convert.optional "ShadowProductionVariants"
          (fun v -> jmespath_of_production_variant_summary_list v)
          x.shadow_production_variants;
        Smaws_Lib.Waiter.Convert.optional "ExplainerConfig"
          (fun v -> jmespath_of_explainer_config v)
          x.explainer_config;
        Smaws_Lib.Waiter.Convert.optional "PendingDeploymentSummary"
          (fun v -> jmespath_of_pending_deployment_summary v)
          x.pending_deployment_summary;
        Smaws_Lib.Waiter.Convert.optional "AsyncInferenceConfig"
          (fun v -> jmespath_of_async_inference_config v)
          x.async_inference_config;
        Smaws_Lib.Waiter.Convert.optional "LastDeploymentConfig"
          (fun v -> jmespath_of_deployment_config v)
          x.last_deployment_config;
        Smaws_Lib.Waiter.Convert.required "LastModifiedTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.last_modified_time);
        Smaws_Lib.Waiter.Convert.required "CreationTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.creation_time);
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.required "EndpointStatus"
          (jmespath_of_endpoint_status x.endpoint_status);
        Smaws_Lib.Waiter.Convert.optional "DataCaptureConfig"
          (fun v -> jmespath_of_data_capture_config_summary v)
          x.data_capture_config;
        Smaws_Lib.Waiter.Convert.optional "ProductionVariants"
          (fun v -> jmespath_of_production_variant_summary_list v)
          x.production_variants;
        Smaws_Lib.Waiter.Convert.optional "EndpointConfigName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.endpoint_config_name;
        Smaws_Lib.Waiter.Convert.required "EndpointArn" (Smaws_Lib.Jmespath.String x.endpoint_arn);
        Smaws_Lib.Waiter.Convert.required "EndpointName" (Smaws_Lib.Jmespath.String x.endpoint_name);
      ]

  and jmespath_of_metrics_config (x : metrics_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MetricPublishFrequencyInSeconds"
          (fun v -> jmespath_of_metric_publish_frequency_in_seconds v)
          x.metric_publish_frequency_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "EnableDetailedObservability"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_detailed_observability;
        Smaws_Lib.Waiter.Convert.optional "EnableEnhancedMetrics"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_enhanced_metrics;
      ]

  and jmespath_of_metric_publish_frequency_in_seconds (x : metric_publish_frequency_in_seconds) =
    Smaws_Lib.Waiter.Convert.of_int
      (match x with
      | FREQ_300_S -> 300
      | FREQ_240_S -> 240
      | FREQ_180_S -> 180
      | FREQ_120_S -> 120
      | FREQ_60_S -> 60
      | FREQ_30_S -> 30
      | FREQ_10_S -> 10
      | Unknown_value v -> v)

  and jmespath_of_production_variant_summary_list (x : production_variant_summary_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_production_variant_summary v) x)

  and jmespath_of_production_variant_summary (x : production_variant_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "CapacityReservationConfig"
          (fun v -> jmespath_of_production_variant_capacity_reservation_summary v)
          x.capacity_reservation_config;
        Smaws_Lib.Waiter.Convert.optional "RoutingConfig"
          (fun v -> jmespath_of_production_variant_routing_config v)
          x.routing_config;
        Smaws_Lib.Waiter.Convert.optional "ManagedInstanceScaling"
          (fun v -> jmespath_of_production_variant_managed_instance_scaling v)
          x.managed_instance_scaling;
        Smaws_Lib.Waiter.Convert.optional "DesiredServerlessConfig"
          (fun v -> jmespath_of_production_variant_serverless_config v)
          x.desired_serverless_config;
        Smaws_Lib.Waiter.Convert.optional "CurrentServerlessConfig"
          (fun v -> jmespath_of_production_variant_serverless_config v)
          x.current_serverless_config;
        Smaws_Lib.Waiter.Convert.optional "VariantStatus"
          (fun v -> jmespath_of_production_variant_status_list v)
          x.variant_status;
        Smaws_Lib.Waiter.Convert.optional "InstancePools"
          (fun v -> jmespath_of_instance_pool_summary_list v)
          x.instance_pools;
        Smaws_Lib.Waiter.Convert.optional "DesiredInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.desired_instance_count;
        Smaws_Lib.Waiter.Convert.optional "CurrentInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.current_instance_count;
        Smaws_Lib.Waiter.Convert.optional "DesiredWeight"
          (fun v -> Smaws_Lib.Jmespath.Number v)
          x.desired_weight;
        Smaws_Lib.Waiter.Convert.optional "CurrentWeight"
          (fun v -> Smaws_Lib.Jmespath.Number v)
          x.current_weight;
        Smaws_Lib.Waiter.Convert.optional "DeployedImages"
          (fun v -> jmespath_of_deployed_images v)
          x.deployed_images;
        Smaws_Lib.Waiter.Convert.required "VariantName" (Smaws_Lib.Jmespath.String x.variant_name);
      ]

  and jmespath_of_production_variant_capacity_reservation_summary
      (x : production_variant_capacity_reservation_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "Ec2CapacityReservations"
          (fun v -> jmespath_of_ec2_capacity_reservations_list v)
          x.ec2_capacity_reservations;
        Smaws_Lib.Waiter.Convert.optional "UsedByCurrentEndpoint"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.used_by_current_endpoint;
        Smaws_Lib.Waiter.Convert.optional "AvailableInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.available_instance_count;
        Smaws_Lib.Waiter.Convert.optional "TotalInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.total_instance_count;
        Smaws_Lib.Waiter.Convert.optional "CapacityReservationPreference"
          (fun v -> jmespath_of_capacity_reservation_preference v)
          x.capacity_reservation_preference;
        Smaws_Lib.Waiter.Convert.optional "MlReservationArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.ml_reservation_arn;
      ]

  and jmespath_of_ec2_capacity_reservations_list (x : ec2_capacity_reservations_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ec2_capacity_reservation v) x)

  and jmespath_of_ec2_capacity_reservation (x : ec2_capacity_reservation) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "UsedByCurrentEndpoint"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.used_by_current_endpoint;
        Smaws_Lib.Waiter.Convert.optional "AvailableInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.available_instance_count;
        Smaws_Lib.Waiter.Convert.optional "TotalInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.total_instance_count;
        Smaws_Lib.Waiter.Convert.optional "Ec2CapacityReservationId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.ec2_capacity_reservation_id;
      ]

  and jmespath_of_capacity_reservation_preference (x : capacity_reservation_preference) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CAPACITY_RESERVATIONS_ONLY -> "capacity-reservations-only"
      | Unknown_value v -> v)

  and jmespath_of_production_variant_routing_config (x : production_variant_routing_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "RoutingStrategy"
          (jmespath_of_routing_strategy x.routing_strategy);
      ]

  and jmespath_of_routing_strategy (x : routing_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | RANDOM -> "RANDOM"
      | LEAST_OUTSTANDING_REQUESTS -> "LEAST_OUTSTANDING_REQUESTS"
      | Unknown_value v -> v)

  and jmespath_of_production_variant_managed_instance_scaling
      (x : production_variant_managed_instance_scaling) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ScaleInPolicy"
          (fun v -> jmespath_of_production_variant_managed_instance_scaling_scale_in_policy v)
          x.scale_in_policy;
        Smaws_Lib.Waiter.Convert.optional "MaxInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_instance_count;
        Smaws_Lib.Waiter.Convert.optional "MinInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.min_instance_count;
        Smaws_Lib.Waiter.Convert.optional "Status"
          (fun v -> jmespath_of_managed_instance_scaling_status v)
          x.status;
      ]

  and jmespath_of_production_variant_managed_instance_scaling_scale_in_policy
      (x : production_variant_managed_instance_scaling_scale_in_policy) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "CooldownInMinutes"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.cooldown_in_minutes;
        Smaws_Lib.Waiter.Convert.optional "MaximumStepSize"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.maximum_step_size;
        Smaws_Lib.Waiter.Convert.required "Strategy"
          (jmespath_of_managed_instance_scaling_scale_in_strategy x.strategy);
      ]

  and jmespath_of_managed_instance_scaling_scale_in_strategy
      (x : managed_instance_scaling_scale_in_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONSOLIDATION -> "CONSOLIDATION"
      | IDLE_RELEASE -> "IDLE_RELEASE"
      | Unknown_value v -> v)

  and jmespath_of_managed_instance_scaling_status (x : managed_instance_scaling_status) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_production_variant_serverless_config (x : production_variant_serverless_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ProvisionedConcurrency"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.provisioned_concurrency;
        Smaws_Lib.Waiter.Convert.required "MaxConcurrency"
          (Smaws_Lib.Waiter.Convert.of_int x.max_concurrency);
        Smaws_Lib.Waiter.Convert.required "MemorySizeInMB"
          (Smaws_Lib.Waiter.Convert.of_int x.memory_size_in_m_b);
      ]

  and jmespath_of_production_variant_status_list (x : production_variant_status_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_production_variant_status v) x)

  and jmespath_of_production_variant_status (x : production_variant_status) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "StartTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.start_time;
        Smaws_Lib.Waiter.Convert.optional "StatusMessage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.status_message;
        Smaws_Lib.Waiter.Convert.required "Status" (jmespath_of_variant_status x.status);
      ]

  and jmespath_of_variant_status (x : variant_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | BAKING -> "Baking"
      | ACTIVATING_TRAFFIC -> "ActivatingTraffic"
      | DELETING -> "Deleting"
      | UPDATING -> "Updating"
      | CREATING -> "Creating"
      | Unknown_value v -> v)

  and jmespath_of_instance_pool_summary_list (x : instance_pool_summary_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_instance_pool_summary v) x)

  and jmespath_of_instance_pool_summary (x : instance_pool_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "CurrentInstanceCount"
          (Smaws_Lib.Waiter.Convert.of_int x.current_instance_count);
        Smaws_Lib.Waiter.Convert.required "InstanceType"
          (jmespath_of_production_variant_instance_type x.instance_type);
      ]

  and jmespath_of_production_variant_instance_type (x : production_variant_instance_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_P5_4XLARGE -> "ml.p5.4xlarge"
      | ML_P6E_GB200_36XLARGE -> "ml.p6e-gb200.36xlarge"
      | ML_P6_B300_48XLARGE -> "ml.p6-b300.48xlarge"
      | ML_P6_B200_48XLARGE -> "ml.p6-b200.48xlarge"
      | ML_C6IN_32XLARGE -> "ml.c6in.32xlarge"
      | ML_C6IN_24XLARGE -> "ml.c6in.24xlarge"
      | ML_C6IN_16XLARGE -> "ml.c6in.16xlarge"
      | ML_C6IN_12XLARGE -> "ml.c6in.12xlarge"
      | ML_C6IN_8XLARGE -> "ml.c6in.8xlarge"
      | ML_C6IN_4XLARGE -> "ml.c6in.4xlarge"
      | ML_C6IN_2XLARGE -> "ml.c6in.2xlarge"
      | ML_C6IN_XLARGE -> "ml.c6in.xlarge"
      | ML_C6IN_LARGE -> "ml.c6in.large"
      | ML_M8G_48XLARGE -> "ml.m8g.48xlarge"
      | ML_M8G_24XLARGE -> "ml.m8g.24xlarge"
      | ML_M8G_16XLARGE -> "ml.m8g.16xlarge"
      | ML_M8G_12XLARGE -> "ml.m8g.12xlarge"
      | ML_M8G_8XLARGE -> "ml.m8g.8xlarge"
      | ML_M8G_4XLARGE -> "ml.m8g.4xlarge"
      | ML_M8G_2XLARGE -> "ml.m8g.2xlarge"
      | ML_M8G_XLARGE -> "ml.m8g.xlarge"
      | ML_M8G_LARGE -> "ml.m8g.large"
      | ML_M8G_MEDIUM -> "ml.m8g.medium"
      | ML_R7GD_16XLARGE -> "ml.r7gd.16xlarge"
      | ML_R7GD_12XLARGE -> "ml.r7gd.12xlarge"
      | ML_R7GD_8XLARGE -> "ml.r7gd.8xlarge"
      | ML_R7GD_4XLARGE -> "ml.r7gd.4xlarge"
      | ML_R7GD_2XLARGE -> "ml.r7gd.2xlarge"
      | ML_R7GD_XLARGE -> "ml.r7gd.xlarge"
      | ML_R7GD_LARGE -> "ml.r7gd.large"
      | ML_R7GD_MEDIUM -> "ml.r7gd.medium"
      | ML_C8G_48XLARGE -> "ml.c8g.48xlarge"
      | ML_C8G_24XLARGE -> "ml.c8g.24xlarge"
      | ML_C8G_16XLARGE -> "ml.c8g.16xlarge"
      | ML_C8G_12XLARGE -> "ml.c8g.12xlarge"
      | ML_C8G_8XLARGE -> "ml.c8g.8xlarge"
      | ML_C8G_4XLARGE -> "ml.c8g.4xlarge"
      | ML_C8G_2XLARGE -> "ml.c8g.2xlarge"
      | ML_C8G_XLARGE -> "ml.c8g.xlarge"
      | ML_C8G_LARGE -> "ml.c8g.large"
      | ML_C8G_MEDIUM -> "ml.c8g.medium"
      | ML_R7I_48XLARGE -> "ml.r7i.48xlarge"
      | ML_R7I_24XLARGE -> "ml.r7i.24xlarge"
      | ML_R7I_16XLARGE -> "ml.r7i.16xlarge"
      | ML_R7I_12XLARGE -> "ml.r7i.12xlarge"
      | ML_R7I_8XLARGE -> "ml.r7i.8xlarge"
      | ML_R7I_4XLARGE -> "ml.r7i.4xlarge"
      | ML_R7I_2XLARGE -> "ml.r7i.2xlarge"
      | ML_R7I_XLARGE -> "ml.r7i.xlarge"
      | ML_R7I_LARGE -> "ml.r7i.large"
      | ML_C7I_48XLARGE -> "ml.c7i.48xlarge"
      | ML_C7I_24XLARGE -> "ml.c7i.24xlarge"
      | ML_C7I_16XLARGE -> "ml.c7i.16xlarge"
      | ML_C7I_12XLARGE -> "ml.c7i.12xlarge"
      | ML_C7I_8XLARGE -> "ml.c7i.8xlarge"
      | ML_C7I_4XLARGE -> "ml.c7i.4xlarge"
      | ML_C7I_2XLARGE -> "ml.c7i.2xlarge"
      | ML_C7I_XLARGE -> "ml.c7i.xlarge"
      | ML_C7I_LARGE -> "ml.c7i.large"
      | ML_M7I_48XLARGE -> "ml.m7i.48xlarge"
      | ML_M7I_24XLARGE -> "ml.m7i.24xlarge"
      | ML_M7I_16XLARGE -> "ml.m7i.16xlarge"
      | ML_M7I_12XLARGE -> "ml.m7i.12xlarge"
      | ML_M7I_8XLARGE -> "ml.m7i.8xlarge"
      | ML_M7I_4XLARGE -> "ml.m7i.4xlarge"
      | ML_M7I_2XLARGE -> "ml.m7i.2xlarge"
      | ML_M7I_XLARGE -> "ml.m7i.xlarge"
      | ML_M7I_LARGE -> "ml.m7i.large"
      | ML_P5EN_48XLARGE -> "ml.p5en.48xlarge"
      | ML_P5E_48XLARGE -> "ml.p5e.48xlarge"
      | ML_P5_48XLARGE -> "ml.p5.48xlarge"
      | ML_INF2_48XLARGE -> "ml.inf2.48xlarge"
      | ML_INF2_24XLARGE -> "ml.inf2.24xlarge"
      | ML_INF2_8XLARGE -> "ml.inf2.8xlarge"
      | ML_INF2_XLARGE -> "ml.inf2.xlarge"
      | ML_TRN2_48XLARGE -> "ml.trn2.48xlarge"
      | ML_TRN1N_32XLARGE -> "ml.trn1n.32xlarge"
      | ML_TRN1_32XLARGE -> "ml.trn1.32xlarge"
      | ML_TRN1_2XLARGE -> "ml.trn1.2xlarge"
      | ML_P4DE_24XLARGE -> "ml.p4de.24xlarge"
      | ML_R6GD_16XLARGE -> "ml.r6gd.16xlarge"
      | ML_R6GD_12XLARGE -> "ml.r6gd.12xlarge"
      | ML_R6GD_8XLARGE -> "ml.r6gd.8xlarge"
      | ML_R6GD_4XLARGE -> "ml.r6gd.4xlarge"
      | ML_R6GD_2XLARGE -> "ml.r6gd.2xlarge"
      | ML_R6GD_XLARGE -> "ml.r6gd.xlarge"
      | ML_R6GD_LARGE -> "ml.r6gd.large"
      | ML_R6G_16XLARGE -> "ml.r6g.16xlarge"
      | ML_R6G_12XLARGE -> "ml.r6g.12xlarge"
      | ML_R6G_8XLARGE -> "ml.r6g.8xlarge"
      | ML_R6G_4XLARGE -> "ml.r6g.4xlarge"
      | ML_R6G_2XLARGE -> "ml.r6g.2xlarge"
      | ML_R6G_XLARGE -> "ml.r6g.xlarge"
      | ML_R6G_LARGE -> "ml.r6g.large"
      | ML_C6GN_16XLARGE -> "ml.c6gn.16xlarge"
      | ML_C6GN_12XLARGE -> "ml.c6gn.12xlarge"
      | ML_C6GN_8XLARGE -> "ml.c6gn.8xlarge"
      | ML_C6GN_4XLARGE -> "ml.c6gn.4xlarge"
      | ML_C6GN_2XLARGE -> "ml.c6gn.2xlarge"
      | ML_C6GN_XLARGE -> "ml.c6gn.xlarge"
      | ML_C6GN_LARGE -> "ml.c6gn.large"
      | ML_C6GD_16XLARGE -> "ml.c6gd.16xlarge"
      | ML_C6GD_12XLARGE -> "ml.c6gd.12xlarge"
      | ML_C6GD_8XLARGE -> "ml.c6gd.8xlarge"
      | ML_C6GD_4XLARGE -> "ml.c6gd.4xlarge"
      | ML_C6GD_2XLARGE -> "ml.c6gd.2xlarge"
      | ML_C6GD_XLARGE -> "ml.c6gd.xlarge"
      | ML_C6GD_LARGE -> "ml.c6gd.large"
      | ML_C6G_16XLARGE -> "ml.c6g.16xlarge"
      | ML_C6G_12XLARGE -> "ml.c6g.12xlarge"
      | ML_C6G_8XLARGE -> "ml.c6g.8xlarge"
      | ML_C6G_4XLARGE -> "ml.c6g.4xlarge"
      | ML_C6G_2XLARGE -> "ml.c6g.2xlarge"
      | ML_C6G_XLARGE -> "ml.c6g.xlarge"
      | ML_C6G_LARGE -> "ml.c6g.large"
      | ML_M6GD_16XLARGE -> "ml.m6gd.16xlarge"
      | ML_M6GD_12XLARGE -> "ml.m6gd.12xlarge"
      | ML_M6GD_8XLARGE -> "ml.m6gd.8xlarge"
      | ML_M6GD_4XLARGE -> "ml.m6gd.4xlarge"
      | ML_M6GD_2XLARGE -> "ml.m6gd.2xlarge"
      | ML_M6GD_XLARGE -> "ml.m6gd.xlarge"
      | ML_M6GD_LARGE -> "ml.m6gd.large"
      | ML_M6G_16XLARGE -> "ml.m6g.16xlarge"
      | ML_M6G_12XLARGE -> "ml.m6g.12xlarge"
      | ML_M6G_8XLARGE -> "ml.m6g.8xlarge"
      | ML_M6G_4XLARGE -> "ml.m6g.4xlarge"
      | ML_M6G_2XLARGE -> "ml.m6g.2xlarge"
      | ML_M6G_XLARGE -> "ml.m6g.xlarge"
      | ML_M6G_LARGE -> "ml.m6g.large"
      | ML_C7G_16XLARGE -> "ml.c7g.16xlarge"
      | ML_C7G_12XLARGE -> "ml.c7g.12xlarge"
      | ML_C7G_8XLARGE -> "ml.c7g.8xlarge"
      | ML_C7G_4XLARGE -> "ml.c7g.4xlarge"
      | ML_C7G_2XLARGE -> "ml.c7g.2xlarge"
      | ML_C7G_XLARGE -> "ml.c7g.xlarge"
      | ML_C7G_LARGE -> "ml.c7g.large"
      | ML_P4D_24XLARGE -> "ml.p4d.24xlarge"
      | ML_G7E_48XLARGE -> "ml.g7e.48xlarge"
      | ML_G7E_24XLARGE -> "ml.g7e.24xlarge"
      | ML_G7E_12XLARGE -> "ml.g7e.12xlarge"
      | ML_G7E_8XLARGE -> "ml.g7e.8xlarge"
      | ML_G7E_4XLARGE -> "ml.g7e.4xlarge"
      | ML_G7E_2XLARGE -> "ml.g7e.2xlarge"
      | ML_G6E_48XLARGE -> "ml.g6e.48xlarge"
      | ML_G6E_24XLARGE -> "ml.g6e.24xlarge"
      | ML_G6E_16XLARGE -> "ml.g6e.16xlarge"
      | ML_G6E_12XLARGE -> "ml.g6e.12xlarge"
      | ML_G6E_8XLARGE -> "ml.g6e.8xlarge"
      | ML_G6E_4XLARGE -> "ml.g6e.4xlarge"
      | ML_G6E_2XLARGE -> "ml.g6e.2xlarge"
      | ML_G6E_XLARGE -> "ml.g6e.xlarge"
      | ML_R8G_48XLARGE -> "ml.r8g.48xlarge"
      | ML_R8G_24XLARGE -> "ml.r8g.24xlarge"
      | ML_R8G_16XLARGE -> "ml.r8g.16xlarge"
      | ML_R8G_12XLARGE -> "ml.r8g.12xlarge"
      | ML_R8G_8XLARGE -> "ml.r8g.8xlarge"
      | ML_R8G_4XLARGE -> "ml.r8g.4xlarge"
      | ML_R8G_2XLARGE -> "ml.r8g.2xlarge"
      | ML_R8G_XLARGE -> "ml.r8g.xlarge"
      | ML_R8G_LARGE -> "ml.r8g.large"
      | ML_R8G_MEDIUM -> "ml.r8g.medium"
      | ML_G6_48XLARGE -> "ml.g6.48xlarge"
      | ML_G6_24XLARGE -> "ml.g6.24xlarge"
      | ML_G6_16XLARGE -> "ml.g6.16xlarge"
      | ML_G6_12XLARGE -> "ml.g6.12xlarge"
      | ML_G6_8XLARGE -> "ml.g6.8xlarge"
      | ML_G6_4XLARGE -> "ml.g6.4xlarge"
      | ML_G6_2XLARGE -> "ml.g6.2xlarge"
      | ML_G6_XLARGE -> "ml.g6.xlarge"
      | ML_G5_48XLARGE -> "ml.g5.48xlarge"
      | ML_G5_24XLARGE -> "ml.g5.24xlarge"
      | ML_G5_16XLARGE -> "ml.g5.16xlarge"
      | ML_G5_12XLARGE -> "ml.g5.12xlarge"
      | ML_G5_8XLARGE -> "ml.g5.8xlarge"
      | ML_G5_4XLARGE -> "ml.g5.4xlarge"
      | ML_G5_2XLARGE -> "ml.g5.2xlarge"
      | ML_G5_XLARGE -> "ml.g5.xlarge"
      | ML_R6I_32XLARGE -> "ml.r6i.32xlarge"
      | ML_R6I_24XLARGE -> "ml.r6i.24xlarge"
      | ML_R6I_16XLARGE -> "ml.r6i.16xlarge"
      | ML_R6I_12XLARGE -> "ml.r6i.12xlarge"
      | ML_R6I_8XLARGE -> "ml.r6i.8xlarge"
      | ML_R6I_4XLARGE -> "ml.r6i.4xlarge"
      | ML_R6I_2XLARGE -> "ml.r6i.2xlarge"
      | ML_R6I_XLARGE -> "ml.r6i.xlarge"
      | ML_R6I_LARGE -> "ml.r6i.large"
      | ML_M6I_32XLARGE -> "ml.m6i.32xlarge"
      | ML_M6I_24XLARGE -> "ml.m6i.24xlarge"
      | ML_M6I_16XLARGE -> "ml.m6i.16xlarge"
      | ML_M6I_12XLARGE -> "ml.m6i.12xlarge"
      | ML_M6I_8XLARGE -> "ml.m6i.8xlarge"
      | ML_M6I_4XLARGE -> "ml.m6i.4xlarge"
      | ML_M6I_2XLARGE -> "ml.m6i.2xlarge"
      | ML_M6I_XLARGE -> "ml.m6i.xlarge"
      | ML_M6I_LARGE -> "ml.m6i.large"
      | ML_C6I_32XLARGE -> "ml.c6i.32xlarge"
      | ML_C6I_24XLARGE -> "ml.c6i.24xlarge"
      | ML_C6I_16XLARGE -> "ml.c6i.16xlarge"
      | ML_C6I_12XLARGE -> "ml.c6i.12xlarge"
      | ML_C6I_8XLARGE -> "ml.c6i.8xlarge"
      | ML_C6I_4XLARGE -> "ml.c6i.4xlarge"
      | ML_C6I_2XLARGE -> "ml.c6i.2xlarge"
      | ML_C6I_XLARGE -> "ml.c6i.xlarge"
      | ML_C6I_LARGE -> "ml.c6i.large"
      | ML_DL1_24XLARGE -> "ml.dl1.24xlarge"
      | ML_INF1_24XLARGE -> "ml.inf1.24xlarge"
      | ML_INF1_6XLARGE -> "ml.inf1.6xlarge"
      | ML_INF1_2XLARGE -> "ml.inf1.2xlarge"
      | ML_INF1_XLARGE -> "ml.inf1.xlarge"
      | ML_R5D_24XLARGE -> "ml.r5d.24xlarge"
      | ML_R5D_12XLARGE -> "ml.r5d.12xlarge"
      | ML_R5D_4XLARGE -> "ml.r5d.4xlarge"
      | ML_R5D_2XLARGE -> "ml.r5d.2xlarge"
      | ML_R5D_XLARGE -> "ml.r5d.xlarge"
      | ML_R5D_LARGE -> "ml.r5d.large"
      | ML_R5_24XLARGE -> "ml.r5.24xlarge"
      | ML_R5_12XLARGE -> "ml.r5.12xlarge"
      | ML_R5_4XLARGE -> "ml.r5.4xlarge"
      | ML_R5_2XLARGE -> "ml.r5.2xlarge"
      | ML_R5_XLARGE -> "ml.r5.xlarge"
      | ML_R5_LARGE -> "ml.r5.large"
      | ML_G4DN_16XLARGE -> "ml.g4dn.16xlarge"
      | ML_G4DN_12XLARGE -> "ml.g4dn.12xlarge"
      | ML_G4DN_8XLARGE -> "ml.g4dn.8xlarge"
      | ML_G4DN_4XLARGE -> "ml.g4dn.4xlarge"
      | ML_G4DN_2XLARGE -> "ml.g4dn.2xlarge"
      | ML_G4DN_XLARGE -> "ml.g4dn.xlarge"
      | ML_C5D_18XLARGE -> "ml.c5d.18xlarge"
      | ML_C5D_9XLARGE -> "ml.c5d.9xlarge"
      | ML_C5D_4XLARGE -> "ml.c5d.4xlarge"
      | ML_C5D_2XLARGE -> "ml.c5d.2xlarge"
      | ML_C5D_XLARGE -> "ml.c5d.xlarge"
      | ML_C5D_LARGE -> "ml.c5d.large"
      | ML_C5_18XLARGE -> "ml.c5.18xlarge"
      | ML_C5_9XLARGE -> "ml.c5.9xlarge"
      | ML_C5_4XLARGE -> "ml.c5.4xlarge"
      | ML_C5_2XLARGE -> "ml.c5.2xlarge"
      | ML_C5_XLARGE -> "ml.c5.xlarge"
      | ML_C5_LARGE -> "ml.c5.large"
      | ML_P3_16XLARGE -> "ml.p3.16xlarge"
      | ML_P3_8XLARGE -> "ml.p3.8xlarge"
      | ML_P3_2XLARGE -> "ml.p3.2xlarge"
      | ML_P2_16XLARGE -> "ml.p2.16xlarge"
      | ML_P2_8XLARGE -> "ml.p2.8xlarge"
      | ML_P2_XLARGE -> "ml.p2.xlarge"
      | ML_C4_8XLARGE -> "ml.c4.8xlarge"
      | ML_C4_4XLARGE -> "ml.c4.4xlarge"
      | ML_C4_2XLARGE -> "ml.c4.2xlarge"
      | ML_C4_XLARGE -> "ml.c4.xlarge"
      | ML_C4_LARGE -> "ml.c4.large"
      | ML_M5D_24XLARGE -> "ml.m5d.24xlarge"
      | ML_M5D_12XLARGE -> "ml.m5d.12xlarge"
      | ML_M5D_4XLARGE -> "ml.m5d.4xlarge"
      | ML_M5D_2XLARGE -> "ml.m5d.2xlarge"
      | ML_M5D_XLARGE -> "ml.m5d.xlarge"
      | ML_M5D_LARGE -> "ml.m5d.large"
      | ML_M5_24XLARGE -> "ml.m5.24xlarge"
      | ML_M5_12XLARGE -> "ml.m5.12xlarge"
      | ML_M5_4XLARGE -> "ml.m5.4xlarge"
      | ML_M5_2XLARGE -> "ml.m5.2xlarge"
      | ML_M5_XLARGE -> "ml.m5.xlarge"
      | ML_M5_LARGE -> "ml.m5.large"
      | ML_M4_16XLARGE -> "ml.m4.16xlarge"
      | ML_M4_10XLARGE -> "ml.m4.10xlarge"
      | ML_M4_4XLARGE -> "ml.m4.4xlarge"
      | ML_M4_2XLARGE -> "ml.m4.2xlarge"
      | ML_M4_XLARGE -> "ml.m4.xlarge"
      | ML_T2_2XLARGE -> "ml.t2.2xlarge"
      | ML_T2_XLARGE -> "ml.t2.xlarge"
      | ML_T2_LARGE -> "ml.t2.large"
      | ML_T2_MEDIUM -> "ml.t2.medium"
      | Unknown_value v -> v)

  and jmespath_of_deployed_images (x : deployed_images) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_deployed_image v) x)

  and jmespath_of_deployed_image (x : deployed_image) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ResolutionTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.resolution_time;
        Smaws_Lib.Waiter.Convert.optional "ResolvedImage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.resolved_image;
        Smaws_Lib.Waiter.Convert.optional "SpecifiedImage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.specified_image;
      ]

  and jmespath_of_explainer_config (x : explainer_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ClarifyExplainerConfig"
          (fun v -> jmespath_of_clarify_explainer_config v)
          x.clarify_explainer_config;
      ]

  and jmespath_of_clarify_explainer_config (x : clarify_explainer_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "ShapConfig"
          (jmespath_of_clarify_shap_config x.shap_config);
        Smaws_Lib.Waiter.Convert.optional "InferenceConfig"
          (fun v -> jmespath_of_clarify_inference_config v)
          x.inference_config;
        Smaws_Lib.Waiter.Convert.optional "EnableExplanations"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.enable_explanations;
      ]

  and jmespath_of_clarify_shap_config (x : clarify_shap_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "TextConfig"
          (fun v -> jmespath_of_clarify_text_config v)
          x.text_config;
        Smaws_Lib.Waiter.Convert.optional "Seed" (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.seed;
        Smaws_Lib.Waiter.Convert.optional "UseLogit"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.use_logit;
        Smaws_Lib.Waiter.Convert.optional "NumberOfSamples"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.number_of_samples;
        Smaws_Lib.Waiter.Convert.required "ShapBaselineConfig"
          (jmespath_of_clarify_shap_baseline_config x.shap_baseline_config);
      ]

  and jmespath_of_clarify_text_config (x : clarify_text_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "Granularity"
          (jmespath_of_clarify_text_granularity x.granularity);
        Smaws_Lib.Waiter.Convert.required "Language" (jmespath_of_clarify_text_language x.language);
      ]

  and jmespath_of_clarify_text_granularity (x : clarify_text_granularity) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PARAGRAPH -> "paragraph"
      | SENTENCE -> "sentence"
      | TOKEN -> "token"
      | Unknown_value v -> v)

  and jmespath_of_clarify_text_language (x : clarify_text_language) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MULTI_LANGUAGE -> "xx"
      | LIGURIAN -> "lij"
      | YORUBA -> "yo"
      | URDU -> "ur"
      | UKRAINIAN -> "uk"
      | TURKISH -> "tr"
      | TELUGU -> "te"
      | TATAR -> "tt"
      | TAMIL -> "ta"
      | TAGALOG -> "tl"
      | SWEDISH -> "sv"
      | SPANISH -> "es"
      | SLOVENIAN -> "sl"
      | SLOVAK -> "sk"
      | SINHALA -> "si"
      | SETSWANA -> "tn"
      | SERBIAN -> "sr"
      | SANSKRIT -> "sa"
      | RUSSIAN -> "ru"
      | ROMANIAN -> "ro"
      | PORTUGUESE -> "pt"
      | POLISH -> "pl"
      | PERSIAN -> "fa"
      | NORWEGIAN_BOKMAL -> "nb"
      | NEPALI -> "ne"
      | MARATHI -> "mr"
      | MALAYALAM -> "ml"
      | MACEDONIAN -> "mk"
      | LUXEMBOURGISH -> "lb"
      | LITHUANIAN -> "lt"
      | LATVIAN -> "lv"
      | KYRGYZ -> "ky"
      | KANNADA -> "kn"
      | ITALIAN -> "it"
      | IRISH -> "ga"
      | INDONESIAN -> "id"
      | ICELANDIC -> "is"
      | HUNGARIAN -> "hu"
      | HINDI -> "hi"
      | HEBREW -> "he"
      | GUJARATI -> "gu"
      | GREEK -> "el"
      | GERMAN -> "de"
      | FRENCH -> "fr"
      | FINNISH -> "fi"
      | ESTONIAN -> "et"
      | ENGLISH -> "en"
      | DUTCH -> "nl"
      | DANISH -> "da"
      | CZECH -> "cs"
      | CROATIAN -> "hr"
      | CHINESE -> "zh"
      | CATALAN -> "ca"
      | BULGARIAN -> "bg"
      | BENGALI -> "bn"
      | BASQUE -> "eu"
      | ARMENIAN -> "hy"
      | ARABIC -> "ar"
      | ALBANIAN -> "sq"
      | AFRIKAANS -> "af"
      | Unknown_value v -> v)

  and jmespath_of_clarify_shap_baseline_config (x : clarify_shap_baseline_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ShapBaselineUri"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.shap_baseline_uri;
        Smaws_Lib.Waiter.Convert.optional "ShapBaseline"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.shap_baseline;
        Smaws_Lib.Waiter.Convert.optional "MimeType"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.mime_type;
      ]

  and jmespath_of_clarify_inference_config (x : clarify_inference_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "FeatureTypes"
          (fun v -> jmespath_of_clarify_feature_types v)
          x.feature_types;
        Smaws_Lib.Waiter.Convert.optional "FeatureHeaders"
          (fun v -> jmespath_of_clarify_feature_headers v)
          x.feature_headers;
        Smaws_Lib.Waiter.Convert.optional "LabelHeaders"
          (fun v -> jmespath_of_clarify_label_headers v)
          x.label_headers;
        Smaws_Lib.Waiter.Convert.optional "LabelAttribute"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.label_attribute;
        Smaws_Lib.Waiter.Convert.optional "ProbabilityAttribute"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.probability_attribute;
        Smaws_Lib.Waiter.Convert.optional "LabelIndex"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.label_index;
        Smaws_Lib.Waiter.Convert.optional "ProbabilityIndex"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.probability_index;
        Smaws_Lib.Waiter.Convert.optional "MaxPayloadInMB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_payload_in_m_b;
        Smaws_Lib.Waiter.Convert.optional "MaxRecordCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_record_count;
        Smaws_Lib.Waiter.Convert.optional "ContentTemplate"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.content_template;
        Smaws_Lib.Waiter.Convert.optional "FeaturesAttribute"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.features_attribute;
      ]

  and jmespath_of_clarify_feature_types (x : clarify_feature_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_clarify_feature_type v) x)

  and jmespath_of_clarify_feature_type (x : clarify_feature_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TEXT -> "text"
      | CATEGORICAL -> "categorical"
      | NUMERICAL -> "numerical"
      | Unknown_value v -> v)

  and jmespath_of_clarify_feature_headers (x : clarify_feature_headers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_clarify_label_headers (x : clarify_label_headers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_pending_deployment_summary (x : pending_deployment_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ShadowProductionVariants"
          (fun v -> jmespath_of_pending_production_variant_summary_list v)
          x.shadow_production_variants;
        Smaws_Lib.Waiter.Convert.optional "StartTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.start_time;
        Smaws_Lib.Waiter.Convert.optional "ProductionVariants"
          (fun v -> jmespath_of_pending_production_variant_summary_list v)
          x.production_variants;
        Smaws_Lib.Waiter.Convert.required "EndpointConfigName"
          (Smaws_Lib.Jmespath.String x.endpoint_config_name);
      ]

  and jmespath_of_pending_production_variant_summary_list
      (x : pending_production_variant_summary_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_pending_production_variant_summary v) x)

  and jmespath_of_pending_production_variant_summary (x : pending_production_variant_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RoutingConfig"
          (fun v -> jmespath_of_production_variant_routing_config v)
          x.routing_config;
        Smaws_Lib.Waiter.Convert.optional "ManagedInstanceScaling"
          (fun v -> jmespath_of_production_variant_managed_instance_scaling v)
          x.managed_instance_scaling;
        Smaws_Lib.Waiter.Convert.optional "DesiredServerlessConfig"
          (fun v -> jmespath_of_production_variant_serverless_config v)
          x.desired_serverless_config;
        Smaws_Lib.Waiter.Convert.optional "CurrentServerlessConfig"
          (fun v -> jmespath_of_production_variant_serverless_config v)
          x.current_serverless_config;
        Smaws_Lib.Waiter.Convert.optional "VariantStatus"
          (fun v -> jmespath_of_production_variant_status_list v)
          x.variant_status;
        Smaws_Lib.Waiter.Convert.optional "AcceleratorType"
          (fun v -> jmespath_of_production_variant_accelerator_type v)
          x.accelerator_type;
        Smaws_Lib.Waiter.Convert.optional "InstancePools"
          (fun v -> jmespath_of_instance_pool_summary_list v)
          x.instance_pools;
        Smaws_Lib.Waiter.Convert.optional "InstanceType"
          (fun v -> jmespath_of_production_variant_instance_type v)
          x.instance_type;
        Smaws_Lib.Waiter.Convert.optional "DesiredInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.desired_instance_count;
        Smaws_Lib.Waiter.Convert.optional "CurrentInstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.current_instance_count;
        Smaws_Lib.Waiter.Convert.optional "DesiredWeight"
          (fun v -> Smaws_Lib.Jmespath.Number v)
          x.desired_weight;
        Smaws_Lib.Waiter.Convert.optional "CurrentWeight"
          (fun v -> Smaws_Lib.Jmespath.Number v)
          x.current_weight;
        Smaws_Lib.Waiter.Convert.optional "DeployedImages"
          (fun v -> jmespath_of_deployed_images v)
          x.deployed_images;
        Smaws_Lib.Waiter.Convert.required "VariantName" (Smaws_Lib.Jmespath.String x.variant_name);
      ]

  and jmespath_of_production_variant_accelerator_type (x : production_variant_accelerator_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_EIA2_XLARGE -> "ml.eia2.xlarge"
      | ML_EIA2_LARGE -> "ml.eia2.large"
      | ML_EIA2_MEDIUM -> "ml.eia2.medium"
      | ML_EIA1_XLARGE -> "ml.eia1.xlarge"
      | ML_EIA1_LARGE -> "ml.eia1.large"
      | ML_EIA1_MEDIUM -> "ml.eia1.medium"
      | Unknown_value v -> v)

  and jmespath_of_async_inference_config (x : async_inference_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "OutputConfig"
          (jmespath_of_async_inference_output_config x.output_config);
        Smaws_Lib.Waiter.Convert.optional "ClientConfig"
          (fun v -> jmespath_of_async_inference_client_config v)
          x.client_config;
      ]

  and jmespath_of_async_inference_output_config (x : async_inference_output_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "S3FailurePath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_failure_path;
        Smaws_Lib.Waiter.Convert.optional "NotificationConfig"
          (fun v -> jmespath_of_async_inference_notification_config v)
          x.notification_config;
        Smaws_Lib.Waiter.Convert.optional "S3OutputPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_output_path;
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
      ]

  and jmespath_of_async_inference_notification_config (x : async_inference_notification_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "IncludeInferenceResponseIn"
          (fun v -> jmespath_of_async_notification_topic_type_list v)
          x.include_inference_response_in;
        Smaws_Lib.Waiter.Convert.optional "ErrorTopic"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.error_topic;
        Smaws_Lib.Waiter.Convert.optional "SuccessTopic"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.success_topic;
      ]

  and jmespath_of_async_notification_topic_type_list (x : async_notification_topic_type_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_async_notification_topic_types v) x)

  and jmespath_of_async_notification_topic_types (x : async_notification_topic_types) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ERROR_NOTIFICATION_TOPIC -> "ERROR_NOTIFICATION_TOPIC"
      | SUCCESS_NOTIFICATION_TOPIC -> "SUCCESS_NOTIFICATION_TOPIC"
      | Unknown_value v -> v)

  and jmespath_of_async_inference_client_config (x : async_inference_client_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MaxConcurrentInvocationsPerInstance"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_concurrent_invocations_per_instance;
      ]

  and jmespath_of_deployment_config (x : deployment_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "AutoRollbackConfiguration"
          (fun v -> jmespath_of_auto_rollback_config v)
          x.auto_rollback_configuration;
        Smaws_Lib.Waiter.Convert.optional "RollingUpdatePolicy"
          (fun v -> jmespath_of_rolling_update_policy v)
          x.rolling_update_policy;
        Smaws_Lib.Waiter.Convert.optional "BlueGreenUpdatePolicy"
          (fun v -> jmespath_of_blue_green_update_policy v)
          x.blue_green_update_policy;
      ]

  and jmespath_of_auto_rollback_config (x : auto_rollback_config) =
    Smaws_Lib.Waiter.Convert.object_
      [ Smaws_Lib.Waiter.Convert.optional "Alarms" (fun v -> jmespath_of_alarm_list v) x.alarms ]

  and jmespath_of_alarm_list (x : alarm_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_alarm v) x)

  and jmespath_of_alarm (x : alarm) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "AlarmName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.alarm_name;
      ]

  and jmespath_of_rolling_update_policy (x : rolling_update_policy) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RollbackMaximumBatchSize"
          (fun v -> jmespath_of_capacity_size v)
          x.rollback_maximum_batch_size;
        Smaws_Lib.Waiter.Convert.optional "MaximumExecutionTimeoutInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.maximum_execution_timeout_in_seconds;
        Smaws_Lib.Waiter.Convert.required "WaitIntervalInSeconds"
          (Smaws_Lib.Waiter.Convert.of_int x.wait_interval_in_seconds);
        Smaws_Lib.Waiter.Convert.required "MaximumBatchSize"
          (jmespath_of_capacity_size x.maximum_batch_size);
      ]

  and jmespath_of_capacity_size (x : capacity_size) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "Value" (Smaws_Lib.Waiter.Convert.of_int x.value);
        Smaws_Lib.Waiter.Convert.required "Type" (jmespath_of_capacity_size_type x.type_);
      ]

  and jmespath_of_capacity_size_type (x : capacity_size_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CAPACITY_PERCENT -> "CAPACITY_PERCENT"
      | INSTANCE_COUNT -> "INSTANCE_COUNT"
      | Unknown_value v -> v)

  and jmespath_of_blue_green_update_policy (x : blue_green_update_policy) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MaximumExecutionTimeoutInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.maximum_execution_timeout_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "TerminationWaitInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.termination_wait_in_seconds;
        Smaws_Lib.Waiter.Convert.required "TrafficRoutingConfiguration"
          (jmespath_of_traffic_routing_config x.traffic_routing_configuration);
      ]

  and jmespath_of_traffic_routing_config (x : traffic_routing_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "LinearStepSize"
          (fun v -> jmespath_of_capacity_size v)
          x.linear_step_size;
        Smaws_Lib.Waiter.Convert.optional "CanarySize"
          (fun v -> jmespath_of_capacity_size v)
          x.canary_size;
        Smaws_Lib.Waiter.Convert.required "WaitIntervalInSeconds"
          (Smaws_Lib.Waiter.Convert.of_int x.wait_interval_in_seconds);
        Smaws_Lib.Waiter.Convert.required "Type" (jmespath_of_traffic_routing_config_type x.type_);
      ]

  and jmespath_of_traffic_routing_config_type (x : traffic_routing_config_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | LINEAR -> "LINEAR"
      | CANARY -> "CANARY"
      | ALL_AT_ONCE -> "ALL_AT_ONCE"
      | Unknown_value v -> v)

  and jmespath_of_endpoint_status (x : endpoint_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATE_ROLLBACK_FAILED -> "UpdateRollbackFailed"
      | FAILED -> "Failed"
      | DELETING -> "Deleting"
      | IN_SERVICE -> "InService"
      | ROLLING_BACK -> "RollingBack"
      | SYSTEM_UPDATING -> "SystemUpdating"
      | UPDATING -> "Updating"
      | CREATING -> "Creating"
      | OUT_OF_SERVICE -> "OutOfService"
      | Unknown_value v -> v)

  and jmespath_of_data_capture_config_summary (x : data_capture_config_summary) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "KmsKeyId" (Smaws_Lib.Jmespath.String x.kms_key_id);
        Smaws_Lib.Waiter.Convert.required "DestinationS3Uri"
          (Smaws_Lib.Jmespath.String x.destination_s3_uri);
        Smaws_Lib.Waiter.Convert.required "CurrentSamplingPercentage"
          (Smaws_Lib.Waiter.Convert.of_int x.current_sampling_percentage);
        Smaws_Lib.Waiter.Convert.required "CaptureStatus"
          (jmespath_of_capture_status x.capture_status);
        Smaws_Lib.Waiter.Convert.required "EnableCapture" (Smaws_Lib.Jmespath.Bool x.enable_capture);
      ]

  and jmespath_of_capture_status (x : capture_status) =
    Smaws_Lib.Jmespath.String
      (match x with STOPPED -> "Stopped" | STARTED -> "Started" | Unknown_value v -> v)

  and jmespath_of_describe_image_response (x : describe_image_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RoleArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.role_arn;
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "ImageStatus"
          (fun v -> jmespath_of_image_status v)
          x.image_status;
        Smaws_Lib.Waiter.Convert.optional "ImageName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.image_name;
        Smaws_Lib.Waiter.Convert.optional "ImageArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.image_arn;
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.optional "DisplayName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.display_name;
        Smaws_Lib.Waiter.Convert.optional "Description"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.description;
        Smaws_Lib.Waiter.Convert.optional "CreationTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.creation_time;
      ]

  and jmespath_of_image_status (x : image_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETING -> "DELETING"
      | UPDATE_FAILED -> "UPDATE_FAILED"
      | UPDATING -> "UPDATING"
      | CREATE_FAILED -> "CREATE_FAILED"
      | CREATED -> "CREATED"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_describe_image_version_response (x : describe_image_version_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ReleaseNotes"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.release_notes;
        Smaws_Lib.Waiter.Convert.optional "Horovod" (fun v -> Smaws_Lib.Jmespath.Bool v) x.horovod;
        Smaws_Lib.Waiter.Convert.optional "Processor" (fun v -> jmespath_of_processor v) x.processor;
        Smaws_Lib.Waiter.Convert.optional "ProgrammingLang"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.programming_lang;
        Smaws_Lib.Waiter.Convert.optional "MLFramework"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.ml_framework;
        Smaws_Lib.Waiter.Convert.optional "JobType" (fun v -> jmespath_of_job_type v) x.job_type;
        Smaws_Lib.Waiter.Convert.optional "VendorGuidance"
          (fun v -> jmespath_of_vendor_guidance v)
          x.vendor_guidance;
        Smaws_Lib.Waiter.Convert.optional "Version"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.version;
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "ImageVersionStatus"
          (fun v -> jmespath_of_image_version_status v)
          x.image_version_status;
        Smaws_Lib.Waiter.Convert.optional "ImageVersionArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.image_version_arn;
        Smaws_Lib.Waiter.Convert.optional "ImageArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.image_arn;
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.optional "CreationTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.creation_time;
        Smaws_Lib.Waiter.Convert.optional "ContainerImage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.container_image;
        Smaws_Lib.Waiter.Convert.optional "BaseImage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.base_image;
      ]

  and jmespath_of_processor (x : processor) =
    Smaws_Lib.Jmespath.String (match x with GPU -> "GPU" | CPU -> "CPU" | Unknown_value v -> v)

  and jmespath_of_job_type (x : job_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NOTEBOOK_KERNEL -> "NOTEBOOK_KERNEL"
      | INFERENCE -> "INFERENCE"
      | TRAINING -> "TRAINING"
      | Unknown_value v -> v)

  and jmespath_of_vendor_guidance (x : vendor_guidance) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ARCHIVED -> "ARCHIVED"
      | TO_BE_ARCHIVED -> "TO_BE_ARCHIVED"
      | STABLE -> "STABLE"
      | NOT_PROVIDED -> "NOT_PROVIDED"
      | Unknown_value v -> v)

  and jmespath_of_image_version_status (x : image_version_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETING -> "DELETING"
      | CREATE_FAILED -> "CREATE_FAILED"
      | CREATED -> "CREATED"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_describe_notebook_instance_output (x : describe_notebook_instance_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "InstanceMetadataServiceConfiguration"
          (fun v -> jmespath_of_instance_metadata_service_configuration v)
          x.instance_metadata_service_configuration;
        Smaws_Lib.Waiter.Convert.optional "PlatformIdentifier"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.platform_identifier;
        Smaws_Lib.Waiter.Convert.optional "RootAccess"
          (fun v -> jmespath_of_root_access v)
          x.root_access;
        Smaws_Lib.Waiter.Convert.optional "AdditionalCodeRepositories"
          (fun v -> jmespath_of_additional_code_repository_names_or_urls v)
          x.additional_code_repositories;
        Smaws_Lib.Waiter.Convert.optional "DefaultCodeRepository"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.default_code_repository;
        Smaws_Lib.Waiter.Convert.optional "AcceleratorTypes"
          (fun v -> jmespath_of_notebook_instance_accelerator_types v)
          x.accelerator_types;
        Smaws_Lib.Waiter.Convert.optional "VolumeSizeInGB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.volume_size_in_g_b;
        Smaws_Lib.Waiter.Convert.optional "DirectInternetAccess"
          (fun v -> jmespath_of_direct_internet_access v)
          x.direct_internet_access;
        Smaws_Lib.Waiter.Convert.optional "NotebookInstanceLifecycleConfigName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.notebook_instance_lifecycle_config_name;
        Smaws_Lib.Waiter.Convert.optional "CreationTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.creation_time;
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "NetworkInterfaceId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.network_interface_id;
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.optional "RoleArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.role_arn;
        Smaws_Lib.Waiter.Convert.optional "SecurityGroups"
          (fun v -> jmespath_of_security_group_ids v)
          x.security_groups;
        Smaws_Lib.Waiter.Convert.optional "SubnetId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.subnet_id;
        Smaws_Lib.Waiter.Convert.optional "IpAddressType"
          (fun v -> jmespath_of_ip_address_type v)
          x.ip_address_type;
        Smaws_Lib.Waiter.Convert.optional "InstanceType"
          (fun v -> jmespath_of_instance_type v)
          x.instance_type;
        Smaws_Lib.Waiter.Convert.optional "Url" (fun v -> Smaws_Lib.Jmespath.String v) x.url;
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.optional "NotebookInstanceStatus"
          (fun v -> jmespath_of_notebook_instance_status v)
          x.notebook_instance_status;
        Smaws_Lib.Waiter.Convert.optional "NotebookInstanceName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.notebook_instance_name;
        Smaws_Lib.Waiter.Convert.optional "NotebookInstanceArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.notebook_instance_arn;
      ]

  and jmespath_of_instance_metadata_service_configuration
      (x : instance_metadata_service_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "MinimumInstanceMetadataServiceVersion"
          (Smaws_Lib.Jmespath.String x.minimum_instance_metadata_service_version);
      ]

  and jmespath_of_root_access (x : root_access) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "Disabled" | ENABLED -> "Enabled" | Unknown_value v -> v)

  and jmespath_of_additional_code_repository_names_or_urls
      (x : additional_code_repository_names_or_urls) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_notebook_instance_accelerator_types (x : notebook_instance_accelerator_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_notebook_instance_accelerator_type v) x)

  and jmespath_of_notebook_instance_accelerator_type (x : notebook_instance_accelerator_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_EIA2_XLARGE -> "ml.eia2.xlarge"
      | ML_EIA2_LARGE -> "ml.eia2.large"
      | ML_EIA2_MEDIUM -> "ml.eia2.medium"
      | ML_EIA1_XLARGE -> "ml.eia1.xlarge"
      | ML_EIA1_LARGE -> "ml.eia1.large"
      | ML_EIA1_MEDIUM -> "ml.eia1.medium"
      | Unknown_value v -> v)

  and jmespath_of_direct_internet_access (x : direct_internet_access) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "Disabled" | ENABLED -> "Enabled" | Unknown_value v -> v)

  and jmespath_of_security_group_ids (x : security_group_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_ip_address_type (x : ip_address_type) =
    Smaws_Lib.Jmespath.String
      (match x with DUALSTACK -> "dualstack" | IPV4 -> "ipv4" | Unknown_value v -> v)

  and jmespath_of_instance_type (x : instance_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_G6E_48XLARGE -> "ml.g6e.48xlarge"
      | ML_G6E_24XLARGE -> "ml.g6e.24xlarge"
      | ML_G6E_16XLARGE -> "ml.g6e.16xlarge"
      | ML_G6E_12XLARGE -> "ml.g6e.12xlarge"
      | ML_G6E_8XLARGE -> "ml.g6e.8xlarge"
      | ML_G6E_4XLARGE -> "ml.g6e.4xlarge"
      | ML_G6E_2XLARGE -> "ml.g6e.2xlarge"
      | ML_G6E_XLARGE -> "ml.g6e.xlarge"
      | ML_P5EN_48XLARGE -> "ml.p5en.48xlarge"
      | ML_P5_4XLARGE -> "ml.p5.4xlarge"
      | ML_G6_48XLARGE -> "ml.g6.48xlarge"
      | ML_G6_24XLARGE -> "ml.g6.24xlarge"
      | ML_G6_16XLARGE -> "ml.g6.16xlarge"
      | ML_G6_12XLARGE -> "ml.g6.12xlarge"
      | ML_G6_8XLARGE -> "ml.g6.8xlarge"
      | ML_G6_4XLARGE -> "ml.g6.4xlarge"
      | ML_G6_2XLARGE -> "ml.g6.2xlarge"
      | ML_G6_XLARGE -> "ml.g6.xlarge"
      | ML_R6ID_32XLARGE -> "ml.r6id.32xlarge"
      | ML_R6ID_24XLARGE -> "ml.r6id.24xlarge"
      | ML_R6ID_16XLARGE -> "ml.r6id.16xlarge"
      | ML_R6ID_12XLARGE -> "ml.r6id.12xlarge"
      | ML_R6ID_8XLARGE -> "ml.r6id.8xlarge"
      | ML_R6ID_4XLARGE -> "ml.r6id.4xlarge"
      | ML_R6ID_2XLARGE -> "ml.r6id.2xlarge"
      | ML_R6ID_XLARGE -> "ml.r6id.xlarge"
      | ML_R6ID_LARGE -> "ml.r6id.large"
      | ML_C6ID_32XLARGE -> "ml.c6id.32xlarge"
      | ML_C6ID_24XLARGE -> "ml.c6id.24xlarge"
      | ML_C6ID_16XLARGE -> "ml.c6id.16xlarge"
      | ML_C6ID_12XLARGE -> "ml.c6id.12xlarge"
      | ML_C6ID_8XLARGE -> "ml.c6id.8xlarge"
      | ML_C6ID_4XLARGE -> "ml.c6id.4xlarge"
      | ML_C6ID_2XLARGE -> "ml.c6id.2xlarge"
      | ML_C6ID_XLARGE -> "ml.c6id.xlarge"
      | ML_C6ID_LARGE -> "ml.c6id.large"
      | ML_M6ID_32XLARGE -> "ml.m6id.32xlarge"
      | ML_M6ID_24XLARGE -> "ml.m6id.24xlarge"
      | ML_M6ID_16XLARGE -> "ml.m6id.16xlarge"
      | ML_M6ID_12XLARGE -> "ml.m6id.12xlarge"
      | ML_M6ID_8XLARGE -> "ml.m6id.8xlarge"
      | ML_M6ID_4XLARGE -> "ml.m6id.4xlarge"
      | ML_M6ID_2XLARGE -> "ml.m6id.2xlarge"
      | ML_M6ID_XLARGE -> "ml.m6id.xlarge"
      | ML_M6ID_LARGE -> "ml.m6id.large"
      | ML_R7I_48XLARGE -> "ml.r7i.48xlarge"
      | ML_R7I_24XLARGE -> "ml.r7i.24xlarge"
      | ML_R7I_16XLARGE -> "ml.r7i.16xlarge"
      | ML_R7I_12XLARGE -> "ml.r7i.12xlarge"
      | ML_R7I_8XLARGE -> "ml.r7i.8xlarge"
      | ML_R7I_4XLARGE -> "ml.r7i.4xlarge"
      | ML_R7I_2XLARGE -> "ml.r7i.2xlarge"
      | ML_R7I_XLARGE -> "ml.r7i.xlarge"
      | ML_R7I_LARGE -> "ml.r7i.large"
      | ML_R6I_32XLARGE -> "ml.r6i.32xlarge"
      | ML_R6I_24XLARGE -> "ml.r6i.24xlarge"
      | ML_R6I_16XLARGE -> "ml.r6i.16xlarge"
      | ML_R6I_12XLARGE -> "ml.r6i.12xlarge"
      | ML_R6I_8XLARGE -> "ml.r6i.8xlarge"
      | ML_R6I_4XLARGE -> "ml.r6i.4xlarge"
      | ML_R6I_2XLARGE -> "ml.r6i.2xlarge"
      | ML_R6I_XLARGE -> "ml.r6i.xlarge"
      | ML_R6I_LARGE -> "ml.r6i.large"
      | ML_C7I_48XLARGE -> "ml.c7i.48xlarge"
      | ML_C7I_24XLARGE -> "ml.c7i.24xlarge"
      | ML_C7I_16XLARGE -> "ml.c7i.16xlarge"
      | ML_C7I_12XLARGE -> "ml.c7i.12xlarge"
      | ML_C7I_8XLARGE -> "ml.c7i.8xlarge"
      | ML_C7I_4XLARGE -> "ml.c7i.4xlarge"
      | ML_C7I_2XLARGE -> "ml.c7i.2xlarge"
      | ML_C7I_XLARGE -> "ml.c7i.xlarge"
      | ML_C7I_LARGE -> "ml.c7i.large"
      | ML_C6I_32XLARGE -> "ml.c6i.32xlarge"
      | ML_C6I_24XLARGE -> "ml.c6i.24xlarge"
      | ML_C6I_16XLARGE -> "ml.c6i.16xlarge"
      | ML_C6I_12XLARGE -> "ml.c6i.12xlarge"
      | ML_C6I_8XLARGE -> "ml.c6i.8xlarge"
      | ML_C6I_4XLARGE -> "ml.c6i.4xlarge"
      | ML_C6I_2XLARGE -> "ml.c6i.2xlarge"
      | ML_C6I_XLARGE -> "ml.c6i.xlarge"
      | ML_C6I_LARGE -> "ml.c6i.large"
      | ML_M7I_48XLARGE -> "ml.m7i.48xlarge"
      | ML_M7I_24XLARGE -> "ml.m7i.24xlarge"
      | ML_M7I_16XLARGE -> "ml.m7i.16xlarge"
      | ML_M7I_12XLARGE -> "ml.m7i.12xlarge"
      | ML_M7I_8XLARGE -> "ml.m7i.8xlarge"
      | ML_M7I_4XLARGE -> "ml.m7i.4xlarge"
      | ML_M7I_2XLARGE -> "ml.m7i.2xlarge"
      | ML_M7I_XLARGE -> "ml.m7i.xlarge"
      | ML_M7I_LARGE -> "ml.m7i.large"
      | ML_M6I_32XLARGE -> "ml.m6i.32xlarge"
      | ML_M6I_24XLARGE -> "ml.m6i.24xlarge"
      | ML_M6I_16XLARGE -> "ml.m6i.16xlarge"
      | ML_M6I_12XLARGE -> "ml.m6i.12xlarge"
      | ML_M6I_8XLARGE -> "ml.m6i.8xlarge"
      | ML_M6I_4XLARGE -> "ml.m6i.4xlarge"
      | ML_M6I_2XLARGE -> "ml.m6i.2xlarge"
      | ML_M6I_XLARGE -> "ml.m6i.xlarge"
      | ML_M6I_LARGE -> "ml.m6i.large"
      | ML_P6_B200_48XLARGE -> "ml.p6-b200.48xlarge"
      | ML_P5_48XLARGE -> "ml.p5.48xlarge"
      | ML_P4DE_24XLARGE -> "ml.p4de.24xlarge"
      | ML_P4D_24XLARGE -> "ml.p4d.24xlarge"
      | ML_INF2_48XLARGE -> "ml.inf2.48xlarge"
      | ML_INF2_24XLARGE -> "ml.inf2.24xlarge"
      | ML_INF2_8XLARGE -> "ml.inf2.8xlarge"
      | ML_INF2_XLARGE -> "ml.inf2.xlarge"
      | ML_TRN1N_32XLARGE -> "ml.trn1n.32xlarge"
      | ML_TRN1_32XLARGE -> "ml.trn1.32xlarge"
      | ML_TRN1_2XLARGE -> "ml.trn1.2xlarge"
      | ML_INF1_24XLARGE -> "ml.inf1.24xlarge"
      | ML_INF1_6XLARGE -> "ml.inf1.6xlarge"
      | ML_INF1_2XLARGE -> "ml.inf1.2xlarge"
      | ML_INF1_XLARGE -> "ml.inf1.xlarge"
      | ML_G5_48XLARGE -> "ml.g5.48xlarge"
      | ML_G5_24XLARGE -> "ml.g5.24xlarge"
      | ML_G5_12XLARGE -> "ml.g5.12xlarge"
      | ML_G5_16XLARGE -> "ml.g5.16xlarge"
      | ML_G5_8XLARGE -> "ml.g5.8xlarge"
      | ML_G5_4XLARGE -> "ml.g5.4xlarge"
      | ML_G5_2XLARGE -> "ml.g5.2xlarge"
      | ML_G5_XLARGE -> "ml.g5.xlarge"
      | ML_R5_24XLARGE -> "ml.r5.24xlarge"
      | ML_R5_16XLARGE -> "ml.r5.16xlarge"
      | ML_R5_12XLARGE -> "ml.r5.12xlarge"
      | ML_R5_8XLARGE -> "ml.r5.8xlarge"
      | ML_R5_4XLARGE -> "ml.r5.4xlarge"
      | ML_R5_2XLARGE -> "ml.r5.2xlarge"
      | ML_R5_XLARGE -> "ml.r5.xlarge"
      | ML_R5_LARGE -> "ml.r5.large"
      | ML_G4DN_16XLARGE -> "ml.g4dn.16xlarge"
      | ML_G4DN_12XLARGE -> "ml.g4dn.12xlarge"
      | ML_G4DN_8XLARGE -> "ml.g4dn.8xlarge"
      | ML_G4DN_4XLARGE -> "ml.g4dn.4xlarge"
      | ML_G4DN_2XLARGE -> "ml.g4dn.2xlarge"
      | ML_G4DN_XLARGE -> "ml.g4dn.xlarge"
      | ML_P3DN_24XLARGE -> "ml.p3dn.24xlarge"
      | ML_P3_16XLARGE -> "ml.p3.16xlarge"
      | ML_P3_8XLARGE -> "ml.p3.8xlarge"
      | ML_P3_2XLARGE -> "ml.p3.2xlarge"
      | ML_P2_16XLARGE -> "ml.p2.16xlarge"
      | ML_P2_8XLARGE -> "ml.p2.8xlarge"
      | ML_P2_XLARGE -> "ml.p2.xlarge"
      | ML_C5D_18XLARGE -> "ml.c5d.18xlarge"
      | ML_C5D_9XLARGE -> "ml.c5d.9xlarge"
      | ML_C5D_4XLARGE -> "ml.c5d.4xlarge"
      | ML_C5D_2XLARGE -> "ml.c5d.2xlarge"
      | ML_C5D_XLARGE -> "ml.c5d.xlarge"
      | ML_C5_18XLARGE -> "ml.c5.18xlarge"
      | ML_C5_9XLARGE -> "ml.c5.9xlarge"
      | ML_C5_4XLARGE -> "ml.c5.4xlarge"
      | ML_C5_2XLARGE -> "ml.c5.2xlarge"
      | ML_C5_XLARGE -> "ml.c5.xlarge"
      | ML_C4_8XLARGE -> "ml.c4.8xlarge"
      | ML_C4_4XLARGE -> "ml.c4.4xlarge"
      | ML_C4_2XLARGE -> "ml.c4.2xlarge"
      | ML_C4_XLARGE -> "ml.c4.xlarge"
      | ML_M5D_24XLARGE -> "ml.m5d.24xlarge"
      | ML_M5D_16XLARGE -> "ml.m5d.16xlarge"
      | ML_M5D_12XLARGE -> "ml.m5d.12xlarge"
      | ML_M5D_8XLARGE -> "ml.m5d.8xlarge"
      | ML_M5D_4XLARGE -> "ml.m5d.4xlarge"
      | ML_M5D_2XLARGE -> "ml.m5d.2xlarge"
      | ML_M5D_XLARGE -> "ml.m5d.xlarge"
      | ML_M5D_LARGE -> "ml.m5d.large"
      | ML_M5_24XLARGE -> "ml.m5.24xlarge"
      | ML_M5_12XLARGE -> "ml.m5.12xlarge"
      | ML_M5_4XLARGE -> "ml.m5.4xlarge"
      | ML_M5_2XLARGE -> "ml.m5.2xlarge"
      | ML_M5_XLARGE -> "ml.m5.xlarge"
      | ML_M4_16XLARGE -> "ml.m4.16xlarge"
      | ML_M4_10XLARGE -> "ml.m4.10xlarge"
      | ML_M4_4XLARGE -> "ml.m4.4xlarge"
      | ML_M4_2XLARGE -> "ml.m4.2xlarge"
      | ML_M4_XLARGE -> "ml.m4.xlarge"
      | ML_T3_2XLARGE -> "ml.t3.2xlarge"
      | ML_T3_XLARGE -> "ml.t3.xlarge"
      | ML_T3_LARGE -> "ml.t3.large"
      | ML_T3_MEDIUM -> "ml.t3.medium"
      | ML_T2_2XLARGE -> "ml.t2.2xlarge"
      | ML_T2_XLARGE -> "ml.t2.xlarge"
      | ML_T2_LARGE -> "ml.t2.large"
      | ML_T2_MEDIUM -> "ml.t2.medium"
      | Unknown_value v -> v)

  and jmespath_of_notebook_instance_status (x : notebook_instance_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Updating -> "Updating"
      | Deleting -> "Deleting"
      | Failed -> "Failed"
      | Stopped -> "Stopped"
      | Stopping -> "Stopping"
      | InService -> "InService"
      | Pending -> "Pending"
      | Unknown_value v -> v)

  and jmespath_of_describe_processing_job_response (x : describe_processing_job_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "TrainingJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.training_job_arn;
        Smaws_Lib.Waiter.Convert.optional "AutoMLJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.auto_ml_job_arn;
        Smaws_Lib.Waiter.Convert.optional "MonitoringScheduleArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.monitoring_schedule_arn;
        Smaws_Lib.Waiter.Convert.required "CreationTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.creation_time);
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "ProcessingStartTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.processing_start_time;
        Smaws_Lib.Waiter.Convert.optional "ProcessingEndTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.processing_end_time;
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.optional "ExitMessage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.exit_message;
        Smaws_Lib.Waiter.Convert.required "ProcessingJobStatus"
          (jmespath_of_processing_job_status x.processing_job_status);
        Smaws_Lib.Waiter.Convert.required "ProcessingJobArn"
          (Smaws_Lib.Jmespath.String x.processing_job_arn);
        Smaws_Lib.Waiter.Convert.optional "ExperimentConfig"
          (fun v -> jmespath_of_experiment_config v)
          x.experiment_config;
        Smaws_Lib.Waiter.Convert.optional "RoleArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.role_arn;
        Smaws_Lib.Waiter.Convert.optional "NetworkConfig"
          (fun v -> jmespath_of_network_config v)
          x.network_config;
        Smaws_Lib.Waiter.Convert.optional "Environment"
          (fun v -> jmespath_of_processing_environment_map v)
          x.environment;
        Smaws_Lib.Waiter.Convert.required "AppSpecification"
          (jmespath_of_app_specification x.app_specification);
        Smaws_Lib.Waiter.Convert.optional "StoppingCondition"
          (fun v -> jmespath_of_processing_stopping_condition v)
          x.stopping_condition;
        Smaws_Lib.Waiter.Convert.required "ProcessingResources"
          (jmespath_of_processing_resources x.processing_resources);
        Smaws_Lib.Waiter.Convert.required "ProcessingJobName"
          (Smaws_Lib.Jmespath.String x.processing_job_name);
        Smaws_Lib.Waiter.Convert.optional "ProcessingOutputConfig"
          (fun v -> jmespath_of_processing_output_config v)
          x.processing_output_config;
        Smaws_Lib.Waiter.Convert.optional "ProcessingInputs"
          (fun v -> jmespath_of_processing_inputs v)
          x.processing_inputs;
      ]

  and jmespath_of_processing_job_status (x : processing_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STOPPED -> "Stopped"
      | STOPPING -> "Stopping"
      | FAILED -> "Failed"
      | COMPLETED -> "Completed"
      | IN_PROGRESS -> "InProgress"
      | Unknown_value v -> v)

  and jmespath_of_experiment_config (x : experiment_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RunName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.run_name;
        Smaws_Lib.Waiter.Convert.optional "TrialComponentDisplayName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.trial_component_display_name;
        Smaws_Lib.Waiter.Convert.optional "TrialName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.trial_name;
        Smaws_Lib.Waiter.Convert.optional "ExperimentName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.experiment_name;
      ]

  and jmespath_of_network_config (x : network_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "VpcConfig"
          (fun v -> jmespath_of_vpc_config v)
          x.vpc_config;
        Smaws_Lib.Waiter.Convert.optional "EnableNetworkIsolation"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_network_isolation;
        Smaws_Lib.Waiter.Convert.optional "EnableInterContainerTrafficEncryption"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_inter_container_traffic_encryption;
      ]

  and jmespath_of_vpc_config (x : vpc_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "Subnets" (jmespath_of_subnets x.subnets);
        Smaws_Lib.Waiter.Convert.required "SecurityGroupIds"
          (jmespath_of_vpc_security_group_ids x.security_group_ids);
      ]

  and jmespath_of_subnets (x : subnets) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_vpc_security_group_ids (x : vpc_security_group_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_processing_environment_map (x : processing_environment_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_app_specification (x : app_specification) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ContainerArguments"
          (fun v -> jmespath_of_container_arguments v)
          x.container_arguments;
        Smaws_Lib.Waiter.Convert.optional "ContainerEntrypoint"
          (fun v -> jmespath_of_container_entrypoint v)
          x.container_entrypoint;
        Smaws_Lib.Waiter.Convert.required "ImageUri" (Smaws_Lib.Jmespath.String x.image_uri);
      ]

  and jmespath_of_container_arguments (x : container_arguments) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_container_entrypoint (x : container_entrypoint) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_processing_stopping_condition (x : processing_stopping_condition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "MaxRuntimeInSeconds"
          (Smaws_Lib.Waiter.Convert.of_int x.max_runtime_in_seconds);
      ]

  and jmespath_of_processing_resources (x : processing_resources) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "ClusterConfig"
          (jmespath_of_processing_cluster_config x.cluster_config);
      ]

  and jmespath_of_processing_cluster_config (x : processing_cluster_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "VolumeKmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.volume_kms_key_id;
        Smaws_Lib.Waiter.Convert.required "VolumeSizeInGB"
          (Smaws_Lib.Waiter.Convert.of_int x.volume_size_in_g_b);
        Smaws_Lib.Waiter.Convert.required "InstanceType"
          (jmespath_of_processing_instance_type x.instance_type);
        Smaws_Lib.Waiter.Convert.required "InstanceCount"
          (Smaws_Lib.Waiter.Convert.of_int x.instance_count);
      ]

  and jmespath_of_processing_instance_type (x : processing_instance_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_G7E_48XLARGE -> "ml.g7e.48xlarge"
      | ML_G7E_24XLARGE -> "ml.g7e.24xlarge"
      | ML_G7E_12XLARGE -> "ml.g7e.12xlarge"
      | ML_G7E_8XLARGE -> "ml.g7e.8xlarge"
      | ML_G7E_4XLARGE -> "ml.g7e.4xlarge"
      | ML_G7E_2XLARGE -> "ml.g7e.2xlarge"
      | ML_P5_4XLARGE -> "ml.p5.4xlarge"
      | ML_R7I_48XLARGE -> "ml.r7i.48xlarge"
      | ML_R7I_24XLARGE -> "ml.r7i.24xlarge"
      | ML_R7I_16XLARGE -> "ml.r7i.16xlarge"
      | ML_R7I_12XLARGE -> "ml.r7i.12xlarge"
      | ML_R7I_8XLARGE -> "ml.r7i.8xlarge"
      | ML_R7I_4XLARGE -> "ml.r7i.4xlarge"
      | ML_R7I_2XLARGE -> "ml.r7i.2xlarge"
      | ML_R7I_XLARGE -> "ml.r7i.xlarge"
      | ML_R7I_LARGE -> "ml.r7i.large"
      | ML_C7I_48XLARGE -> "ml.c7i.48xlarge"
      | ML_C7I_24XLARGE -> "ml.c7i.24xlarge"
      | ML_C7I_16XLARGE -> "ml.c7i.16xlarge"
      | ML_C7I_12XLARGE -> "ml.c7i.12xlarge"
      | ML_C7I_8XLARGE -> "ml.c7i.8xlarge"
      | ML_C7I_4XLARGE -> "ml.c7i.4xlarge"
      | ML_C7I_2XLARGE -> "ml.c7i.2xlarge"
      | ML_C7I_XLARGE -> "ml.c7i.xlarge"
      | ML_C7I_LARGE -> "ml.c7i.large"
      | ML_M7I_48XLARGE -> "ml.m7i.48xlarge"
      | ML_M7I_24XLARGE -> "ml.m7i.24xlarge"
      | ML_M7I_16XLARGE -> "ml.m7i.16xlarge"
      | ML_M7I_12XLARGE -> "ml.m7i.12xlarge"
      | ML_M7I_8XLARGE -> "ml.m7i.8xlarge"
      | ML_M7I_4XLARGE -> "ml.m7i.4xlarge"
      | ML_M7I_2XLARGE -> "ml.m7i.2xlarge"
      | ML_M7I_XLARGE -> "ml.m7i.xlarge"
      | ML_M7I_LARGE -> "ml.m7i.large"
      | ML_C6I_32XLARGE -> "ml.c6i.32xlarge"
      | ML_C6I_24XLARGE -> "ml.c6i.24xlarge"
      | ML_C6I_16XLARGE -> "ml.c6i.16xlarge"
      | ML_C6I_12XLARGE -> "ml.c6i.12xlarge"
      | ML_C6I_8XLARGE -> "ml.c6i.8xlarge"
      | ML_C6I_4XLARGE -> "ml.c6i.4xlarge"
      | ML_C6I_2XLARGE -> "ml.c6i.2xlarge"
      | ML_C6I_XLARGE -> "ml.c6i.xlarge"
      | ML_M6I_32XLARGE -> "ml.m6i.32xlarge"
      | ML_M6I_24XLARGE -> "ml.m6i.24xlarge"
      | ML_M6I_16XLARGE -> "ml.m6i.16xlarge"
      | ML_M6I_12XLARGE -> "ml.m6i.12xlarge"
      | ML_M6I_8XLARGE -> "ml.m6i.8xlarge"
      | ML_M6I_4XLARGE -> "ml.m6i.4xlarge"
      | ML_M6I_2XLARGE -> "ml.m6i.2xlarge"
      | ML_M6I_XLARGE -> "ml.m6i.xlarge"
      | ML_M6I_LARGE -> "ml.m6i.large"
      | ML_G6E_48XLARGE -> "ml.g6e.48xlarge"
      | ML_G6E_24XLARGE -> "ml.g6e.24xlarge"
      | ML_G6E_16XLARGE -> "ml.g6e.16xlarge"
      | ML_G6E_12XLARGE -> "ml.g6e.12xlarge"
      | ML_G6E_8XLARGE -> "ml.g6e.8xlarge"
      | ML_G6E_4XLARGE -> "ml.g6e.4xlarge"
      | ML_G6E_2XLARGE -> "ml.g6e.2xlarge"
      | ML_G6E_XLARGE -> "ml.g6e.xlarge"
      | ML_G6_48XLARGE -> "ml.g6.48xlarge"
      | ML_G6_24XLARGE -> "ml.g6.24xlarge"
      | ML_G6_16XLARGE -> "ml.g6.16xlarge"
      | ML_G6_12XLARGE -> "ml.g6.12xlarge"
      | ML_G6_8XLARGE -> "ml.g6.8xlarge"
      | ML_G6_4XLARGE -> "ml.g6.4xlarge"
      | ML_G6_2XLARGE -> "ml.g6.2xlarge"
      | ML_G6_XLARGE -> "ml.g6.xlarge"
      | ML_R5D_24XLARGE -> "ml.r5d.24xlarge"
      | ML_R5D_16XLARGE -> "ml.r5d.16xlarge"
      | ML_R5D_12XLARGE -> "ml.r5d.12xlarge"
      | ML_R5D_8XLARGE -> "ml.r5d.8xlarge"
      | ML_R5D_4XLARGE -> "ml.r5d.4xlarge"
      | ML_R5D_2XLARGE -> "ml.r5d.2xlarge"
      | ML_R5D_XLARGE -> "ml.r5d.xlarge"
      | ML_R5D_LARGE -> "ml.r5d.large"
      | ML_G5_48XLARGE -> "ml.g5.48xlarge"
      | ML_G5_24XLARGE -> "ml.g5.24xlarge"
      | ML_G5_12XLARGE -> "ml.g5.12xlarge"
      | ML_G5_16XLARGE -> "ml.g5.16xlarge"
      | ML_G5_8XLARGE -> "ml.g5.8xlarge"
      | ML_G5_4XLARGE -> "ml.g5.4xlarge"
      | ML_G5_2XLARGE -> "ml.g5.2xlarge"
      | ML_G5_XLARGE -> "ml.g5.xlarge"
      | ML_G4DN_16XLARGE -> "ml.g4dn.16xlarge"
      | ML_G4DN_12XLARGE -> "ml.g4dn.12xlarge"
      | ML_G4DN_8XLARGE -> "ml.g4dn.8xlarge"
      | ML_G4DN_4XLARGE -> "ml.g4dn.4xlarge"
      | ML_G4DN_2XLARGE -> "ml.g4dn.2xlarge"
      | ML_G4DN_XLARGE -> "ml.g4dn.xlarge"
      | ML_R5_24XLARGE -> "ml.r5.24xlarge"
      | ML_R5_16XLARGE -> "ml.r5.16xlarge"
      | ML_R5_12XLARGE -> "ml.r5.12xlarge"
      | ML_R5_8XLARGE -> "ml.r5.8xlarge"
      | ML_R5_4XLARGE -> "ml.r5.4xlarge"
      | ML_R5_2XLARGE -> "ml.r5.2xlarge"
      | ML_R5_XLARGE -> "ml.r5.xlarge"
      | ML_R5_LARGE -> "ml.r5.large"
      | ML_M5_24XLARGE -> "ml.m5.24xlarge"
      | ML_M5_12XLARGE -> "ml.m5.12xlarge"
      | ML_M5_4XLARGE -> "ml.m5.4xlarge"
      | ML_M5_2XLARGE -> "ml.m5.2xlarge"
      | ML_M5_XLARGE -> "ml.m5.xlarge"
      | ML_M5_LARGE -> "ml.m5.large"
      | ML_C5_18XLARGE -> "ml.c5.18xlarge"
      | ML_C5_9XLARGE -> "ml.c5.9xlarge"
      | ML_C5_4XLARGE -> "ml.c5.4xlarge"
      | ML_C5_2XLARGE -> "ml.c5.2xlarge"
      | ML_C5_XLARGE -> "ml.c5.xlarge"
      | ML_P3_16XLARGE -> "ml.p3.16xlarge"
      | ML_P3_8XLARGE -> "ml.p3.8xlarge"
      | ML_P3_2XLARGE -> "ml.p3.2xlarge"
      | ML_P2_16XLARGE -> "ml.p2.16xlarge"
      | ML_P2_8XLARGE -> "ml.p2.8xlarge"
      | ML_P2_XLARGE -> "ml.p2.xlarge"
      | ML_C4_8XLARGE -> "ml.c4.8xlarge"
      | ML_C4_4XLARGE -> "ml.c4.4xlarge"
      | ML_C4_2XLARGE -> "ml.c4.2xlarge"
      | ML_C4_XLARGE -> "ml.c4.xlarge"
      | ML_M4_16XLARGE -> "ml.m4.16xlarge"
      | ML_M4_10XLARGE -> "ml.m4.10xlarge"
      | ML_M4_4XLARGE -> "ml.m4.4xlarge"
      | ML_M4_2XLARGE -> "ml.m4.2xlarge"
      | ML_M4_XLARGE -> "ml.m4.xlarge"
      | ML_T3_2XLARGE -> "ml.t3.2xlarge"
      | ML_T3_XLARGE -> "ml.t3.xlarge"
      | ML_T3_LARGE -> "ml.t3.large"
      | ML_T3_MEDIUM -> "ml.t3.medium"
      | Unknown_value v -> v)

  and jmespath_of_processing_output_config (x : processing_output_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.required "Outputs" (jmespath_of_processing_outputs x.outputs);
      ]

  and jmespath_of_processing_outputs (x : processing_outputs) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_processing_output v) x)

  and jmespath_of_processing_output (x : processing_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "AppManaged"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.app_managed;
        Smaws_Lib.Waiter.Convert.optional "FeatureStoreOutput"
          (fun v -> jmespath_of_processing_feature_store_output v)
          x.feature_store_output;
        Smaws_Lib.Waiter.Convert.optional "S3Output"
          (fun v -> jmespath_of_processing_s3_output v)
          x.s3_output;
        Smaws_Lib.Waiter.Convert.required "OutputName" (Smaws_Lib.Jmespath.String x.output_name);
      ]

  and jmespath_of_processing_feature_store_output (x : processing_feature_store_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "FeatureGroupName"
          (Smaws_Lib.Jmespath.String x.feature_group_name);
      ]

  and jmespath_of_processing_s3_output (x : processing_s3_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "S3UploadMode"
          (jmespath_of_processing_s3_upload_mode x.s3_upload_mode);
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.required "S3Uri" (Smaws_Lib.Jmespath.String x.s3_uri);
      ]

  and jmespath_of_processing_s3_upload_mode (x : processing_s3_upload_mode) =
    Smaws_Lib.Jmespath.String
      (match x with END_OF_JOB -> "EndOfJob" | CONTINUOUS -> "Continuous" | Unknown_value v -> v)

  and jmespath_of_processing_inputs (x : processing_inputs) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_processing_input v) x)

  and jmespath_of_processing_input (x : processing_input) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "DatasetDefinition"
          (fun v -> jmespath_of_dataset_definition v)
          x.dataset_definition;
        Smaws_Lib.Waiter.Convert.optional "S3Input"
          (fun v -> jmespath_of_processing_s3_input v)
          x.s3_input;
        Smaws_Lib.Waiter.Convert.optional "AppManaged"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.app_managed;
        Smaws_Lib.Waiter.Convert.required "InputName" (Smaws_Lib.Jmespath.String x.input_name);
      ]

  and jmespath_of_dataset_definition (x : dataset_definition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "InputMode"
          (fun v -> jmespath_of_input_mode v)
          x.input_mode;
        Smaws_Lib.Waiter.Convert.optional "DataDistributionType"
          (fun v -> jmespath_of_data_distribution_type v)
          x.data_distribution_type;
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.optional "RedshiftDatasetDefinition"
          (fun v -> jmespath_of_redshift_dataset_definition v)
          x.redshift_dataset_definition;
        Smaws_Lib.Waiter.Convert.optional "AthenaDatasetDefinition"
          (fun v -> jmespath_of_athena_dataset_definition v)
          x.athena_dataset_definition;
      ]

  and jmespath_of_input_mode (x : input_mode) =
    Smaws_Lib.Jmespath.String
      (match x with FILE -> "File" | PIPE -> "Pipe" | Unknown_value v -> v)

  and jmespath_of_data_distribution_type (x : data_distribution_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SHARDEDBYS3KEY -> "ShardedByS3Key"
      | FULLYREPLICATED -> "FullyReplicated"
      | Unknown_value v -> v)

  and jmespath_of_redshift_dataset_definition (x : redshift_dataset_definition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "OutputCompression"
          (fun v -> jmespath_of_redshift_result_compression_type v)
          x.output_compression;
        Smaws_Lib.Waiter.Convert.required "OutputFormat"
          (jmespath_of_redshift_result_format x.output_format);
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.required "OutputS3Uri" (Smaws_Lib.Jmespath.String x.output_s3_uri);
        Smaws_Lib.Waiter.Convert.required "ClusterRoleArn"
          (Smaws_Lib.Jmespath.String x.cluster_role_arn);
        Smaws_Lib.Waiter.Convert.required "QueryString" (Smaws_Lib.Jmespath.String x.query_string);
        Smaws_Lib.Waiter.Convert.required "DbUser" (Smaws_Lib.Jmespath.String x.db_user);
        Smaws_Lib.Waiter.Convert.required "Database" (Smaws_Lib.Jmespath.String x.database);
        Smaws_Lib.Waiter.Convert.required "ClusterId" (Smaws_Lib.Jmespath.String x.cluster_id);
      ]

  and jmespath_of_redshift_result_compression_type (x : redshift_result_compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SNAPPY -> "SNAPPY"
      | ZSTD -> "ZSTD"
      | BZIP2 -> "BZIP2"
      | GZIP -> "GZIP"
      | NONE -> "None"
      | Unknown_value v -> v)

  and jmespath_of_redshift_result_format (x : redshift_result_format) =
    Smaws_Lib.Jmespath.String
      (match x with CSV -> "CSV" | PARQUET -> "PARQUET" | Unknown_value v -> v)

  and jmespath_of_athena_dataset_definition (x : athena_dataset_definition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "OutputCompression"
          (fun v -> jmespath_of_athena_result_compression_type v)
          x.output_compression;
        Smaws_Lib.Waiter.Convert.required "OutputFormat"
          (jmespath_of_athena_result_format x.output_format);
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.required "OutputS3Uri" (Smaws_Lib.Jmespath.String x.output_s3_uri);
        Smaws_Lib.Waiter.Convert.optional "WorkGroup"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.work_group;
        Smaws_Lib.Waiter.Convert.required "QueryString" (Smaws_Lib.Jmespath.String x.query_string);
        Smaws_Lib.Waiter.Convert.required "Database" (Smaws_Lib.Jmespath.String x.database);
        Smaws_Lib.Waiter.Convert.required "Catalog" (Smaws_Lib.Jmespath.String x.catalog);
      ]

  and jmespath_of_athena_result_compression_type (x : athena_result_compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with ZLIB -> "ZLIB" | SNAPPY -> "SNAPPY" | GZIP -> "GZIP" | Unknown_value v -> v)

  and jmespath_of_athena_result_format (x : athena_result_format) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TEXTFILE -> "TEXTFILE"
      | JSON -> "JSON"
      | AVRO -> "AVRO"
      | ORC -> "ORC"
      | PARQUET -> "PARQUET"
      | Unknown_value v -> v)

  and jmespath_of_processing_s3_input (x : processing_s3_input) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "S3CompressionType"
          (fun v -> jmespath_of_processing_s3_compression_type v)
          x.s3_compression_type;
        Smaws_Lib.Waiter.Convert.optional "S3DataDistributionType"
          (fun v -> jmespath_of_processing_s3_data_distribution_type v)
          x.s3_data_distribution_type;
        Smaws_Lib.Waiter.Convert.optional "S3InputMode"
          (fun v -> jmespath_of_processing_s3_input_mode v)
          x.s3_input_mode;
        Smaws_Lib.Waiter.Convert.required "S3DataType"
          (jmespath_of_processing_s3_data_type x.s3_data_type);
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.required "S3Uri" (Smaws_Lib.Jmespath.String x.s3_uri);
      ]

  and jmespath_of_processing_s3_compression_type (x : processing_s3_compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with GZIP -> "Gzip" | NONE -> "None" | Unknown_value v -> v)

  and jmespath_of_processing_s3_data_distribution_type (x : processing_s3_data_distribution_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SHARDEDBYS3KEY -> "ShardedByS3Key"
      | FULLYREPLICATED -> "FullyReplicated"
      | Unknown_value v -> v)

  and jmespath_of_processing_s3_input_mode (x : processing_s3_input_mode) =
    Smaws_Lib.Jmespath.String
      (match x with FILE -> "File" | PIPE -> "Pipe" | Unknown_value v -> v)

  and jmespath_of_processing_s3_data_type (x : processing_s3_data_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | S3_PREFIX -> "S3Prefix"
      | MANIFEST_FILE -> "ManifestFile"
      | Unknown_value v -> v)

  and jmespath_of_describe_training_job_response (x : describe_training_job_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "OutputModelPackageArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.output_model_package_arn;
        Smaws_Lib.Waiter.Convert.optional "ProgressInfo"
          (fun v -> jmespath_of_training_progress_info v)
          x.progress_info;
        Smaws_Lib.Waiter.Convert.optional "MlflowDetails"
          (fun v -> jmespath_of_mlflow_details v)
          x.mlflow_details;
        Smaws_Lib.Waiter.Convert.optional "ModelPackageConfig"
          (fun v -> jmespath_of_model_package_config v)
          x.model_package_config;
        Smaws_Lib.Waiter.Convert.optional "MlflowConfig"
          (fun v -> jmespath_of_mlflow_config v)
          x.mlflow_config;
        Smaws_Lib.Waiter.Convert.optional "ServerlessJobConfig"
          (fun v -> jmespath_of_serverless_job_config v)
          x.serverless_job_config;
        Smaws_Lib.Waiter.Convert.optional "InfraCheckConfig"
          (fun v -> jmespath_of_infra_check_config v)
          x.infra_check_config;
        Smaws_Lib.Waiter.Convert.optional "RemoteDebugConfig"
          (fun v -> jmespath_of_remote_debug_config v)
          x.remote_debug_config;
        Smaws_Lib.Waiter.Convert.optional "RetryStrategy"
          (fun v -> jmespath_of_retry_strategy v)
          x.retry_strategy;
        Smaws_Lib.Waiter.Convert.optional "Environment"
          (fun v -> jmespath_of_training_environment_map v)
          x.environment;
        Smaws_Lib.Waiter.Convert.optional "ProfilingStatus"
          (fun v -> jmespath_of_profiling_status v)
          x.profiling_status;
        Smaws_Lib.Waiter.Convert.optional "ProfilerRuleEvaluationStatuses"
          (fun v -> jmespath_of_profiler_rule_evaluation_statuses v)
          x.profiler_rule_evaluation_statuses;
        Smaws_Lib.Waiter.Convert.optional "ProfilerRuleConfigurations"
          (fun v -> jmespath_of_profiler_rule_configurations v)
          x.profiler_rule_configurations;
        Smaws_Lib.Waiter.Convert.optional "ProfilerConfig"
          (fun v -> jmespath_of_profiler_config v)
          x.profiler_config;
        Smaws_Lib.Waiter.Convert.optional "DebugRuleEvaluationStatuses"
          (fun v -> jmespath_of_debug_rule_evaluation_statuses v)
          x.debug_rule_evaluation_statuses;
        Smaws_Lib.Waiter.Convert.optional "TensorBoardOutputConfig"
          (fun v -> jmespath_of_tensor_board_output_config v)
          x.tensor_board_output_config;
        Smaws_Lib.Waiter.Convert.optional "DebugRuleConfigurations"
          (fun v -> jmespath_of_debug_rule_configurations v)
          x.debug_rule_configurations;
        Smaws_Lib.Waiter.Convert.optional "ExperimentConfig"
          (fun v -> jmespath_of_experiment_config v)
          x.experiment_config;
        Smaws_Lib.Waiter.Convert.optional "DebugHookConfig"
          (fun v -> jmespath_of_debug_hook_config v)
          x.debug_hook_config;
        Smaws_Lib.Waiter.Convert.optional "BillableTokenCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.billable_token_count;
        Smaws_Lib.Waiter.Convert.optional "BillableTimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.billable_time_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "TrainingTimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.training_time_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "CheckpointConfig"
          (fun v -> jmespath_of_checkpoint_config v)
          x.checkpoint_config;
        Smaws_Lib.Waiter.Convert.optional "EnableManagedSpotTraining"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_managed_spot_training;
        Smaws_Lib.Waiter.Convert.optional "EnableInterContainerTrafficEncryption"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_inter_container_traffic_encryption;
        Smaws_Lib.Waiter.Convert.optional "EnableNetworkIsolation"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_network_isolation;
        Smaws_Lib.Waiter.Convert.optional "FinalMetricDataList"
          (fun v -> jmespath_of_final_metric_data_list v)
          x.final_metric_data_list;
        Smaws_Lib.Waiter.Convert.optional "SecondaryStatusTransitions"
          (fun v -> jmespath_of_secondary_status_transitions v)
          x.secondary_status_transitions;
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "TrainingEndTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.training_end_time;
        Smaws_Lib.Waiter.Convert.optional "TrainingStartTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.training_start_time;
        Smaws_Lib.Waiter.Convert.required "CreationTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.creation_time);
        Smaws_Lib.Waiter.Convert.required "StoppingCondition"
          (jmespath_of_stopping_condition x.stopping_condition);
        Smaws_Lib.Waiter.Convert.optional "VpcConfig"
          (fun v -> jmespath_of_vpc_config v)
          x.vpc_config;
        Smaws_Lib.Waiter.Convert.optional "WarmPoolStatus"
          (fun v -> jmespath_of_warm_pool_status v)
          x.warm_pool_status;
        Smaws_Lib.Waiter.Convert.optional "ResourceConfig"
          (fun v -> jmespath_of_resource_config v)
          x.resource_config;
        Smaws_Lib.Waiter.Convert.optional "OutputDataConfig"
          (fun v -> jmespath_of_output_data_config v)
          x.output_data_config;
        Smaws_Lib.Waiter.Convert.optional "InputDataConfig"
          (fun v -> jmespath_of_input_data_config v)
          x.input_data_config;
        Smaws_Lib.Waiter.Convert.optional "RoleArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.role_arn;
        Smaws_Lib.Waiter.Convert.optional "AlgorithmSpecification"
          (fun v -> jmespath_of_algorithm_specification v)
          x.algorithm_specification;
        Smaws_Lib.Waiter.Convert.optional "HyperParameters"
          (fun v -> jmespath_of_hyper_parameters v)
          x.hyper_parameters;
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.required "SecondaryStatus"
          (jmespath_of_secondary_status x.secondary_status);
        Smaws_Lib.Waiter.Convert.required "TrainingJobStatus"
          (jmespath_of_training_job_status x.training_job_status);
        Smaws_Lib.Waiter.Convert.required "ModelArtifacts"
          (jmespath_of_model_artifacts x.model_artifacts);
        Smaws_Lib.Waiter.Convert.optional "AutoMLJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.auto_ml_job_arn;
        Smaws_Lib.Waiter.Convert.optional "LabelingJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.labeling_job_arn;
        Smaws_Lib.Waiter.Convert.optional "TuningJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.tuning_job_arn;
        Smaws_Lib.Waiter.Convert.required "TrainingJobArn"
          (Smaws_Lib.Jmespath.String x.training_job_arn);
        Smaws_Lib.Waiter.Convert.required "TrainingJobName"
          (Smaws_Lib.Jmespath.String x.training_job_name);
      ]

  and jmespath_of_training_progress_info (x : training_progress_info) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MaxEpoch"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.max_epoch;
        Smaws_Lib.Waiter.Convert.optional "CurrentEpoch"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.current_epoch;
        Smaws_Lib.Waiter.Convert.optional "CurrentStep"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.current_step;
        Smaws_Lib.Waiter.Convert.optional "TotalStepCountPerEpoch"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.total_step_count_per_epoch;
      ]

  and jmespath_of_mlflow_details (x : mlflow_details) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MlflowRunId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.mlflow_run_id;
        Smaws_Lib.Waiter.Convert.optional "MlflowExperimentId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.mlflow_experiment_id;
      ]

  and jmespath_of_model_package_config (x : model_package_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "SourceModelPackageArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.source_model_package_arn;
        Smaws_Lib.Waiter.Convert.required "ModelPackageGroupArn"
          (Smaws_Lib.Jmespath.String x.model_package_group_arn);
      ]

  and jmespath_of_mlflow_config (x : mlflow_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MlflowRunName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.mlflow_run_name;
        Smaws_Lib.Waiter.Convert.optional "MlflowExperimentName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.mlflow_experiment_name;
        Smaws_Lib.Waiter.Convert.required "MlflowResourceArn"
          (Smaws_Lib.Jmespath.String x.mlflow_resource_arn);
      ]

  and jmespath_of_serverless_job_config (x : serverless_job_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "EvaluatorArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.evaluator_arn;
        Smaws_Lib.Waiter.Convert.optional "EvaluationType"
          (fun v -> jmespath_of_evaluation_type v)
          x.evaluation_type;
        Smaws_Lib.Waiter.Convert.optional "Peft" (fun v -> jmespath_of_peft v) x.peft;
        Smaws_Lib.Waiter.Convert.optional "CustomizationTechnique"
          (fun v -> jmespath_of_customization_technique v)
          x.customization_technique;
        Smaws_Lib.Waiter.Convert.required "JobType" (jmespath_of_serverless_job_type x.job_type);
        Smaws_Lib.Waiter.Convert.optional "AcceptEula"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.accept_eula;
        Smaws_Lib.Waiter.Convert.required "BaseModelArn"
          (Smaws_Lib.Jmespath.String x.base_model_arn);
      ]

  and jmespath_of_evaluation_type (x : evaluation_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | BENCHMARK_EVALUATION -> "BenchmarkEvaluation"
      | CUSTOM_SCORER_EVALUATION -> "CustomScorerEvaluation"
      | LLMAJ_EVALUATION -> "LLMAJEvaluation"
      | Unknown_value v -> v)

  and jmespath_of_peft (x : peft) =
    Smaws_Lib.Jmespath.String (match x with LORA -> "LORA" | Unknown_value v -> v)

  and jmespath_of_customization_technique (x : customization_technique) =
    Smaws_Lib.Jmespath.String
      (match x with
      | RLAIF -> "RLAIF"
      | RLVR -> "RLVR"
      | DPO -> "DPO"
      | SFT -> "SFT"
      | Unknown_value v -> v)

  and jmespath_of_serverless_job_type (x : serverless_job_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EVALUATION -> "Evaluation"
      | FINE_TUNING -> "FineTuning"
      | Unknown_value v -> v)

  and jmespath_of_infra_check_config (x : infra_check_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "EnableInfraCheck"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_infra_check;
      ]

  and jmespath_of_remote_debug_config (x : remote_debug_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "EnableRemoteDebug"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_remote_debug;
      ]

  and jmespath_of_retry_strategy (x : retry_strategy) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "MaximumRetryAttempts"
          (Smaws_Lib.Waiter.Convert.of_int x.maximum_retry_attempts);
      ]

  and jmespath_of_training_environment_map (x : training_environment_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_profiling_status (x : profiling_status) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "Disabled" | ENABLED -> "Enabled" | Unknown_value v -> v)

  and jmespath_of_profiler_rule_evaluation_statuses (x : profiler_rule_evaluation_statuses) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_profiler_rule_evaluation_status v) x)

  and jmespath_of_profiler_rule_evaluation_status (x : profiler_rule_evaluation_status) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "StatusDetails"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.status_details;
        Smaws_Lib.Waiter.Convert.optional "RuleEvaluationStatus"
          (fun v -> jmespath_of_rule_evaluation_status v)
          x.rule_evaluation_status;
        Smaws_Lib.Waiter.Convert.optional "RuleEvaluationJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.rule_evaluation_job_arn;
        Smaws_Lib.Waiter.Convert.optional "RuleConfigurationName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.rule_configuration_name;
      ]

  and jmespath_of_rule_evaluation_status (x : rule_evaluation_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STOPPED -> "Stopped"
      | STOPPING -> "Stopping"
      | ERROR -> "Error"
      | ISSUES_FOUND -> "IssuesFound"
      | NO_ISSUES_FOUND -> "NoIssuesFound"
      | IN_PROGRESS -> "InProgress"
      | Unknown_value v -> v)

  and jmespath_of_profiler_rule_configurations (x : profiler_rule_configurations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_profiler_rule_configuration v) x)

  and jmespath_of_profiler_rule_configuration (x : profiler_rule_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RuleParameters"
          (fun v -> jmespath_of_rule_parameters v)
          x.rule_parameters;
        Smaws_Lib.Waiter.Convert.optional "VolumeSizeInGB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.volume_size_in_g_b;
        Smaws_Lib.Waiter.Convert.optional "InstanceType"
          (fun v -> jmespath_of_processing_instance_type v)
          x.instance_type;
        Smaws_Lib.Waiter.Convert.required "RuleEvaluatorImage"
          (Smaws_Lib.Jmespath.String x.rule_evaluator_image);
        Smaws_Lib.Waiter.Convert.optional "S3OutputPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_output_path;
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.required "RuleConfigurationName"
          (Smaws_Lib.Jmespath.String x.rule_configuration_name);
      ]

  and jmespath_of_rule_parameters (x : rule_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_profiler_config (x : profiler_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "DisableProfiler"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.disable_profiler;
        Smaws_Lib.Waiter.Convert.optional "ProfilingParameters"
          (fun v -> jmespath_of_profiling_parameters v)
          x.profiling_parameters;
        Smaws_Lib.Waiter.Convert.optional "ProfilingIntervalInMilliseconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
          x.profiling_interval_in_milliseconds;
        Smaws_Lib.Waiter.Convert.optional "S3OutputPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_output_path;
      ]

  and jmespath_of_profiling_parameters (x : profiling_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_debug_rule_evaluation_statuses (x : debug_rule_evaluation_statuses) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_debug_rule_evaluation_status v) x)

  and jmespath_of_debug_rule_evaluation_status (x : debug_rule_evaluation_status) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "LastModifiedTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.last_modified_time;
        Smaws_Lib.Waiter.Convert.optional "StatusDetails"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.status_details;
        Smaws_Lib.Waiter.Convert.optional "RuleEvaluationStatus"
          (fun v -> jmespath_of_rule_evaluation_status v)
          x.rule_evaluation_status;
        Smaws_Lib.Waiter.Convert.optional "RuleEvaluationJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.rule_evaluation_job_arn;
        Smaws_Lib.Waiter.Convert.optional "RuleConfigurationName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.rule_configuration_name;
      ]

  and jmespath_of_tensor_board_output_config (x : tensor_board_output_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "S3OutputPath"
          (Smaws_Lib.Jmespath.String x.s3_output_path);
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
      ]

  and jmespath_of_debug_rule_configurations (x : debug_rule_configurations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_debug_rule_configuration v) x)

  and jmespath_of_debug_rule_configuration (x : debug_rule_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "RuleParameters"
          (fun v -> jmespath_of_rule_parameters v)
          x.rule_parameters;
        Smaws_Lib.Waiter.Convert.optional "VolumeSizeInGB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.volume_size_in_g_b;
        Smaws_Lib.Waiter.Convert.optional "InstanceType"
          (fun v -> jmespath_of_processing_instance_type v)
          x.instance_type;
        Smaws_Lib.Waiter.Convert.required "RuleEvaluatorImage"
          (Smaws_Lib.Jmespath.String x.rule_evaluator_image);
        Smaws_Lib.Waiter.Convert.optional "S3OutputPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.s3_output_path;
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.required "RuleConfigurationName"
          (Smaws_Lib.Jmespath.String x.rule_configuration_name);
      ]

  and jmespath_of_debug_hook_config (x : debug_hook_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "CollectionConfigurations"
          (fun v -> jmespath_of_collection_configurations v)
          x.collection_configurations;
        Smaws_Lib.Waiter.Convert.optional "HookParameters"
          (fun v -> jmespath_of_hook_parameters v)
          x.hook_parameters;
        Smaws_Lib.Waiter.Convert.required "S3OutputPath"
          (Smaws_Lib.Jmespath.String x.s3_output_path);
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
      ]

  and jmespath_of_collection_configurations (x : collection_configurations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_collection_configuration v) x)

  and jmespath_of_collection_configuration (x : collection_configuration) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "CollectionParameters"
          (fun v -> jmespath_of_collection_parameters v)
          x.collection_parameters;
        Smaws_Lib.Waiter.Convert.optional "CollectionName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.collection_name;
      ]

  and jmespath_of_collection_parameters (x : collection_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_hook_parameters (x : hook_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_checkpoint_config (x : checkpoint_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "LocalPath"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.local_path;
        Smaws_Lib.Waiter.Convert.required "S3Uri" (Smaws_Lib.Jmespath.String x.s3_uri);
      ]

  and jmespath_of_final_metric_data_list (x : final_metric_data_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_metric_data v) x)

  and jmespath_of_metric_data (x : metric_data) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "Timestamp"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.timestamp;
        Smaws_Lib.Waiter.Convert.optional "Value" (fun v -> Smaws_Lib.Jmespath.Number v) x.value;
        Smaws_Lib.Waiter.Convert.optional "MetricName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.metric_name;
      ]

  and jmespath_of_secondary_status_transitions (x : secondary_status_transitions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_secondary_status_transition v) x)

  and jmespath_of_secondary_status_transition (x : secondary_status_transition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "StatusMessage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.status_message;
        Smaws_Lib.Waiter.Convert.optional "EndTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.end_time;
        Smaws_Lib.Waiter.Convert.required "StartTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.start_time);
        Smaws_Lib.Waiter.Convert.required "Status" (jmespath_of_secondary_status x.status);
      ]

  and jmespath_of_secondary_status (x : secondary_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PENDING -> "Pending"
      | RESTARTING -> "Restarting"
      | UPDATING -> "Updating"
      | MAX_WAIT_TIME_EXCEEDED -> "MaxWaitTimeExceeded"
      | INTERRUPTED -> "Interrupted"
      | FAILED -> "Failed"
      | COMPLETED -> "Completed"
      | MAX_RUNTIME_EXCEEDED -> "MaxRuntimeExceeded"
      | STOPPED -> "Stopped"
      | STOPPING -> "Stopping"
      | UPLOADING -> "Uploading"
      | TRAINING -> "Training"
      | DOWNLOADING_TRAINING_IMAGE -> "DownloadingTrainingImage"
      | DOWNLOADING -> "Downloading"
      | PREPARING_TRAINING_STACK -> "PreparingTrainingStack"
      | LAUNCHING_ML_INSTANCES -> "LaunchingMLInstances"
      | STARTING -> "Starting"
      | Unknown_value v -> v)

  and jmespath_of_stopping_condition (x : stopping_condition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "MaxPendingTimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_pending_time_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "MaxWaitTimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_wait_time_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "MaxRuntimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_runtime_in_seconds;
      ]

  and jmespath_of_warm_pool_status (x : warm_pool_status) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ReusedByJob"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.reused_by_job;
        Smaws_Lib.Waiter.Convert.optional "ResourceRetainedBillableTimeInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.resource_retained_billable_time_in_seconds;
        Smaws_Lib.Waiter.Convert.required "Status" (jmespath_of_warm_pool_resource_status x.status);
      ]

  and jmespath_of_warm_pool_resource_status (x : warm_pool_resource_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INUSE -> "InUse"
      | REUSED -> "Reused"
      | TERMINATED -> "Terminated"
      | AVAILABLE -> "Available"
      | Unknown_value v -> v)

  and jmespath_of_resource_config (x : resource_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "InstancePlacementConfig"
          (fun v -> jmespath_of_instance_placement_config v)
          x.instance_placement_config;
        Smaws_Lib.Waiter.Convert.optional "TrainingPlanArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.training_plan_arn;
        Smaws_Lib.Waiter.Convert.optional "InstanceGroups"
          (fun v -> jmespath_of_instance_groups v)
          x.instance_groups;
        Smaws_Lib.Waiter.Convert.optional "KeepAlivePeriodInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.keep_alive_period_in_seconds;
        Smaws_Lib.Waiter.Convert.optional "VolumeKmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.volume_kms_key_id;
        Smaws_Lib.Waiter.Convert.optional "VolumeSizeInGB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.volume_size_in_g_b;
        Smaws_Lib.Waiter.Convert.optional "InstanceCount"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.instance_count;
        Smaws_Lib.Waiter.Convert.optional "InstanceType"
          (fun v -> jmespath_of_training_instance_type v)
          x.instance_type;
      ]

  and jmespath_of_instance_placement_config (x : instance_placement_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "PlacementSpecifications"
          (fun v -> jmespath_of_placement_specifications v)
          x.placement_specifications;
        Smaws_Lib.Waiter.Convert.optional "EnableMultipleJobs"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_multiple_jobs;
      ]

  and jmespath_of_placement_specifications (x : placement_specifications) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_placement_specification v) x)

  and jmespath_of_placement_specification (x : placement_specification) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "InstanceCount"
          (Smaws_Lib.Waiter.Convert.of_int x.instance_count);
        Smaws_Lib.Waiter.Convert.optional "UltraServerId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.ultra_server_id;
      ]

  and jmespath_of_instance_groups (x : instance_groups) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_instance_group v) x)

  and jmespath_of_instance_group (x : instance_group) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "InstanceGroupName"
          (Smaws_Lib.Jmespath.String x.instance_group_name);
        Smaws_Lib.Waiter.Convert.required "InstanceCount"
          (Smaws_Lib.Waiter.Convert.of_int x.instance_count);
        Smaws_Lib.Waiter.Convert.required "InstanceType"
          (jmespath_of_training_instance_type x.instance_type);
      ]

  and jmespath_of_training_instance_type (x : training_instance_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_G7E_48XLARGE -> "ml.g7e.48xlarge"
      | ML_G7E_24XLARGE -> "ml.g7e.24xlarge"
      | ML_G7E_12XLARGE -> "ml.g7e.12xlarge"
      | ML_G7E_8XLARGE -> "ml.g7e.8xlarge"
      | ML_G7E_4XLARGE -> "ml.g7e.4xlarge"
      | ML_G7E_2XLARGE -> "ml.g7e.2xlarge"
      | ML_P6_B300_48XLARGE -> "ml.p6-b300.48xlarge"
      | ML_P5_4XLARGE -> "ml.p5.4xlarge"
      | ML_P6E_GB200_36XLARGE -> "ml.p6e-gb200.36xlarge"
      | ML_R7I_48XLARGE -> "ml.r7i.48xlarge"
      | ML_R7I_24XLARGE -> "ml.r7i.24xlarge"
      | ML_R7I_16XLARGE -> "ml.r7i.16xlarge"
      | ML_R7I_12XLARGE -> "ml.r7i.12xlarge"
      | ML_R7I_8XLARGE -> "ml.r7i.8xlarge"
      | ML_R7I_4XLARGE -> "ml.r7i.4xlarge"
      | ML_R7I_2XLARGE -> "ml.r7i.2xlarge"
      | ML_R7I_XLARGE -> "ml.r7i.xlarge"
      | ML_R7I_LARGE -> "ml.r7i.large"
      | ML_C7I_48XLARGE -> "ml.c7i.48xlarge"
      | ML_C7I_24XLARGE -> "ml.c7i.24xlarge"
      | ML_C7I_16XLARGE -> "ml.c7i.16xlarge"
      | ML_C7I_12XLARGE -> "ml.c7i.12xlarge"
      | ML_C7I_8XLARGE -> "ml.c7i.8xlarge"
      | ML_C7I_4XLARGE -> "ml.c7i.4xlarge"
      | ML_C7I_2XLARGE -> "ml.c7i.2xlarge"
      | ML_C7I_XLARGE -> "ml.c7i.xlarge"
      | ML_C7I_LARGE -> "ml.c7i.large"
      | ML_M7I_48XLARGE -> "ml.m7i.48xlarge"
      | ML_M7I_24XLARGE -> "ml.m7i.24xlarge"
      | ML_M7I_16XLARGE -> "ml.m7i.16xlarge"
      | ML_M7I_12XLARGE -> "ml.m7i.12xlarge"
      | ML_M7I_8XLARGE -> "ml.m7i.8xlarge"
      | ML_M7I_4XLARGE -> "ml.m7i.4xlarge"
      | ML_M7I_2XLARGE -> "ml.m7i.2xlarge"
      | ML_M7I_XLARGE -> "ml.m7i.xlarge"
      | ML_M7I_LARGE -> "ml.m7i.large"
      | ML_P6_B200_48XLARGE -> "ml.p6-b200.48xlarge"
      | ML_R5_24XLARGE -> "ml.r5.24xlarge"
      | ML_R5_16XLARGE -> "ml.r5.16xlarge"
      | ML_R5_12XLARGE -> "ml.r5.12xlarge"
      | ML_R5_8XLARGE -> "ml.r5.8xlarge"
      | ML_R5_4XLARGE -> "ml.r5.4xlarge"
      | ML_R5_2XLARGE -> "ml.r5.2xlarge"
      | ML_R5_XLARGE -> "ml.r5.xlarge"
      | ML_R5_LARGE -> "ml.r5.large"
      | ML_T3_2XLARGE -> "ml.t3.2xlarge"
      | ML_T3_XLARGE -> "ml.t3.xlarge"
      | ML_T3_LARGE -> "ml.t3.large"
      | ML_T3_MEDIUM -> "ml.t3.medium"
      | ML_R5D_24XLARGE -> "ml.r5d.24xlarge"
      | ML_R5D_16XLARGE -> "ml.r5d.16xlarge"
      | ML_R5D_12XLARGE -> "ml.r5d.12xlarge"
      | ML_R5D_8XLARGE -> "ml.r5d.8xlarge"
      | ML_R5D_4XLARGE -> "ml.r5d.4xlarge"
      | ML_R5D_2XLARGE -> "ml.r5d.2xlarge"
      | ML_R5D_XLARGE -> "ml.r5d.xlarge"
      | ML_R5D_LARGE -> "ml.r5d.large"
      | ML_C6I_32XLARGE -> "ml.c6i.32xlarge"
      | ML_C6I_24XLARGE -> "ml.c6i.24xlarge"
      | ML_C6I_16XLARGE -> "ml.c6i.16xlarge"
      | ML_C6I_12XLARGE -> "ml.c6i.12xlarge"
      | ML_C6I_4XLARGE -> "ml.c6i.4xlarge"
      | ML_C6I_8XLARGE -> "ml.c6i.8xlarge"
      | ML_C6I_2XLARGE -> "ml.c6i.2xlarge"
      | ML_C6I_XLARGE -> "ml.c6i.xlarge"
      | ML_M6I_32XLARGE -> "ml.m6i.32xlarge"
      | ML_M6I_24XLARGE -> "ml.m6i.24xlarge"
      | ML_M6I_16XLARGE -> "ml.m6i.16xlarge"
      | ML_M6I_12XLARGE -> "ml.m6i.12xlarge"
      | ML_M6I_8XLARGE -> "ml.m6i.8xlarge"
      | ML_M6I_4XLARGE -> "ml.m6i.4xlarge"
      | ML_M6I_2XLARGE -> "ml.m6i.2xlarge"
      | ML_M6I_XLARGE -> "ml.m6i.xlarge"
      | ML_M6I_LARGE -> "ml.m6i.large"
      | ML_TRN2_48XLARGE -> "ml.trn2.48xlarge"
      | ML_TRN1N_32XLARGE -> "ml.trn1n.32xlarge"
      | ML_TRN1_32XLARGE -> "ml.trn1.32xlarge"
      | ML_TRN1_2XLARGE -> "ml.trn1.2xlarge"
      | ML_G6E_48XLARGE -> "ml.g6e.48xlarge"
      | ML_G6E_24XLARGE -> "ml.g6e.24xlarge"
      | ML_G6E_12XLARGE -> "ml.g6e.12xlarge"
      | ML_G6E_16XLARGE -> "ml.g6e.16xlarge"
      | ML_G6E_8XLARGE -> "ml.g6e.8xlarge"
      | ML_G6E_4XLARGE -> "ml.g6e.4xlarge"
      | ML_G6E_2XLARGE -> "ml.g6e.2xlarge"
      | ML_G6E_XLARGE -> "ml.g6e.xlarge"
      | ML_G6_48XLARGE -> "ml.g6.48xlarge"
      | ML_G6_24XLARGE -> "ml.g6.24xlarge"
      | ML_G6_12XLARGE -> "ml.g6.12xlarge"
      | ML_G6_16XLARGE -> "ml.g6.16xlarge"
      | ML_G6_8XLARGE -> "ml.g6.8xlarge"
      | ML_G6_4XLARGE -> "ml.g6.4xlarge"
      | ML_G6_2XLARGE -> "ml.g6.2xlarge"
      | ML_G6_XLARGE -> "ml.g6.xlarge"
      | ML_G5_48XLARGE -> "ml.g5.48xlarge"
      | ML_G5_24XLARGE -> "ml.g5.24xlarge"
      | ML_G5_12XLARGE -> "ml.g5.12xlarge"
      | ML_G5_16XLARGE -> "ml.g5.16xlarge"
      | ML_G5_8XLARGE -> "ml.g5.8xlarge"
      | ML_G5_4XLARGE -> "ml.g5.4xlarge"
      | ML_G5_2XLARGE -> "ml.g5.2xlarge"
      | ML_G5_XLARGE -> "ml.g5.xlarge"
      | ML_C5N_18XLARGE -> "ml.c5n.18xlarge"
      | ML_C5N_9XLARGE -> "ml.c5n.9xlarge"
      | ML_C5N_4XLARGE -> "ml.c5n.4xlarge"
      | ML_C5N_2XLARGE -> "ml.c5n.2xlarge"
      | ML_C5N_XLARGE -> "ml.c5n.xlarge"
      | ML_C5_18XLARGE -> "ml.c5.18xlarge"
      | ML_C5_9XLARGE -> "ml.c5.9xlarge"
      | ML_C5_4XLARGE -> "ml.c5.4xlarge"
      | ML_C5_2XLARGE -> "ml.c5.2xlarge"
      | ML_C5_XLARGE -> "ml.c5.xlarge"
      | ML_P5EN_48XLARGE -> "ml.p5en.48xlarge"
      | ML_P5E_48XLARGE -> "ml.p5e.48xlarge"
      | ML_P5_48XLARGE -> "ml.p5.48xlarge"
      | ML_P4DE_24XLARGE -> "ml.p4de.24xlarge"
      | ML_P4D_24XLARGE -> "ml.p4d.24xlarge"
      | ML_P3DN_24XLARGE -> "ml.p3dn.24xlarge"
      | ML_P3_16XLARGE -> "ml.p3.16xlarge"
      | ML_P3_8XLARGE -> "ml.p3.8xlarge"
      | ML_P3_2XLARGE -> "ml.p3.2xlarge"
      | ML_P2_16XLARGE -> "ml.p2.16xlarge"
      | ML_P2_8XLARGE -> "ml.p2.8xlarge"
      | ML_P2_XLARGE -> "ml.p2.xlarge"
      | ML_C4_8XLARGE -> "ml.c4.8xlarge"
      | ML_C4_4XLARGE -> "ml.c4.4xlarge"
      | ML_C4_2XLARGE -> "ml.c4.2xlarge"
      | ML_C4_XLARGE -> "ml.c4.xlarge"
      | ML_M5_24XLARGE -> "ml.m5.24xlarge"
      | ML_M5_12XLARGE -> "ml.m5.12xlarge"
      | ML_M5_4XLARGE -> "ml.m5.4xlarge"
      | ML_M5_2XLARGE -> "ml.m5.2xlarge"
      | ML_M5_XLARGE -> "ml.m5.xlarge"
      | ML_M5_LARGE -> "ml.m5.large"
      | ML_G4DN_16XLARGE -> "ml.g4dn.16xlarge"
      | ML_G4DN_12XLARGE -> "ml.g4dn.12xlarge"
      | ML_G4DN_8XLARGE -> "ml.g4dn.8xlarge"
      | ML_G4DN_4XLARGE -> "ml.g4dn.4xlarge"
      | ML_G4DN_2XLARGE -> "ml.g4dn.2xlarge"
      | ML_G4DN_XLARGE -> "ml.g4dn.xlarge"
      | ML_M4_16XLARGE -> "ml.m4.16xlarge"
      | ML_M4_10XLARGE -> "ml.m4.10xlarge"
      | ML_M4_4XLARGE -> "ml.m4.4xlarge"
      | ML_M4_2XLARGE -> "ml.m4.2xlarge"
      | ML_M4_XLARGE -> "ml.m4.xlarge"
      | Unknown_value v -> v)

  and jmespath_of_output_data_config (x : output_data_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "CompressionType"
          (fun v -> jmespath_of_output_compression_type v)
          x.compression_type;
        Smaws_Lib.Waiter.Convert.required "S3OutputPath"
          (Smaws_Lib.Jmespath.String x.s3_output_path);
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
      ]

  and jmespath_of_output_compression_type (x : output_compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with NONE -> "NONE" | GZIP -> "GZIP" | Unknown_value v -> v)

  and jmespath_of_input_data_config (x : input_data_config) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_channel v) x)

  and jmespath_of_channel (x : channel) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ShuffleConfig"
          (fun v -> jmespath_of_shuffle_config v)
          x.shuffle_config;
        Smaws_Lib.Waiter.Convert.optional "InputMode"
          (fun v -> jmespath_of_training_input_mode v)
          x.input_mode;
        Smaws_Lib.Waiter.Convert.optional "RecordWrapperType"
          (fun v -> jmespath_of_record_wrapper v)
          x.record_wrapper_type;
        Smaws_Lib.Waiter.Convert.optional "CompressionType"
          (fun v -> jmespath_of_compression_type v)
          x.compression_type;
        Smaws_Lib.Waiter.Convert.optional "ContentType"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.content_type;
        Smaws_Lib.Waiter.Convert.required "DataSource" (jmespath_of_data_source x.data_source);
        Smaws_Lib.Waiter.Convert.required "ChannelName" (Smaws_Lib.Jmespath.String x.channel_name);
      ]

  and jmespath_of_shuffle_config (x : shuffle_config) =
    Smaws_Lib.Waiter.Convert.object_
      [ Smaws_Lib.Waiter.Convert.required "Seed" (Smaws_Lib.Waiter.Convert.of_int64 x.seed) ]

  and jmespath_of_training_input_mode (x : training_input_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FASTFILE -> "FastFile"
      | FILE -> "File"
      | PIPE -> "Pipe"
      | Unknown_value v -> v)

  and jmespath_of_record_wrapper (x : record_wrapper) =
    Smaws_Lib.Jmespath.String
      (match x with RECORDIO -> "RecordIO" | NONE -> "None" | Unknown_value v -> v)

  and jmespath_of_compression_type (x : compression_type) =
    Smaws_Lib.Jmespath.String
      (match x with GZIP -> "Gzip" | NONE -> "None" | Unknown_value v -> v)

  and jmespath_of_data_source (x : data_source) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "DatasetSource"
          (fun v -> jmespath_of_dataset_source v)
          x.dataset_source;
        Smaws_Lib.Waiter.Convert.optional "FileSystemDataSource"
          (fun v -> jmespath_of_file_system_data_source v)
          x.file_system_data_source;
        Smaws_Lib.Waiter.Convert.optional "S3DataSource"
          (fun v -> jmespath_of_s3_data_source v)
          x.s3_data_source;
      ]

  and jmespath_of_dataset_source (x : dataset_source) =
    Smaws_Lib.Waiter.Convert.object_
      [ Smaws_Lib.Waiter.Convert.required "DatasetArn" (Smaws_Lib.Jmespath.String x.dataset_arn) ]

  and jmespath_of_file_system_data_source (x : file_system_data_source) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "DirectoryPath"
          (Smaws_Lib.Jmespath.String x.directory_path);
        Smaws_Lib.Waiter.Convert.required "FileSystemType"
          (jmespath_of_file_system_type x.file_system_type);
        Smaws_Lib.Waiter.Convert.required "FileSystemAccessMode"
          (jmespath_of_file_system_access_mode x.file_system_access_mode);
        Smaws_Lib.Waiter.Convert.required "FileSystemId"
          (Smaws_Lib.Jmespath.String x.file_system_id);
      ]

  and jmespath_of_file_system_type (x : file_system_type) =
    Smaws_Lib.Jmespath.String
      (match x with FSXLUSTRE -> "FSxLustre" | EFS -> "EFS" | Unknown_value v -> v)

  and jmespath_of_file_system_access_mode (x : file_system_access_mode) =
    Smaws_Lib.Jmespath.String (match x with RO -> "ro" | RW -> "rw" | Unknown_value v -> v)

  and jmespath_of_s3_data_source (x : s3_data_source) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "HubAccessConfig"
          (fun v -> jmespath_of_hub_access_config v)
          x.hub_access_config;
        Smaws_Lib.Waiter.Convert.optional "ModelAccessConfig"
          (fun v -> jmespath_of_model_access_config v)
          x.model_access_config;
        Smaws_Lib.Waiter.Convert.optional "InstanceGroupNames"
          (fun v -> jmespath_of_instance_group_names v)
          x.instance_group_names;
        Smaws_Lib.Waiter.Convert.optional "AttributeNames"
          (fun v -> jmespath_of_attribute_names v)
          x.attribute_names;
        Smaws_Lib.Waiter.Convert.optional "S3DataDistributionType"
          (fun v -> jmespath_of_s3_data_distribution v)
          x.s3_data_distribution_type;
        Smaws_Lib.Waiter.Convert.required "S3Uri" (Smaws_Lib.Jmespath.String x.s3_uri);
        Smaws_Lib.Waiter.Convert.required "S3DataType" (jmespath_of_s3_data_type x.s3_data_type);
      ]

  and jmespath_of_hub_access_config (x : hub_access_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "HubContentArn"
          (Smaws_Lib.Jmespath.String x.hub_content_arn);
      ]

  and jmespath_of_model_access_config (x : model_access_config) =
    Smaws_Lib.Waiter.Convert.object_
      [ Smaws_Lib.Waiter.Convert.required "AcceptEula" (Smaws_Lib.Jmespath.Bool x.accept_eula) ]

  and jmespath_of_instance_group_names (x : instance_group_names) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_attribute_names (x : attribute_names) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_s3_data_distribution (x : s3_data_distribution) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SHARDED_BY_S3_KEY -> "ShardedByS3Key"
      | FULLY_REPLICATED -> "FullyReplicated"
      | Unknown_value v -> v)

  and jmespath_of_s3_data_type (x : s3_data_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CONVERSE -> "Converse"
      | AUGMENTED_MANIFEST_FILE -> "AugmentedManifestFile"
      | S3_PREFIX -> "S3Prefix"
      | MANIFEST_FILE -> "ManifestFile"
      | Unknown_value v -> v)

  and jmespath_of_algorithm_specification (x : algorithm_specification) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "TrainingImageConfig"
          (fun v -> jmespath_of_training_image_config v)
          x.training_image_config;
        Smaws_Lib.Waiter.Convert.optional "ContainerArguments"
          (fun v -> jmespath_of_training_container_arguments v)
          x.container_arguments;
        Smaws_Lib.Waiter.Convert.optional "ContainerEntrypoint"
          (fun v -> jmespath_of_training_container_entrypoint v)
          x.container_entrypoint;
        Smaws_Lib.Waiter.Convert.optional "EnableSageMakerMetricsTimeSeries"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.enable_sage_maker_metrics_time_series;
        Smaws_Lib.Waiter.Convert.optional "MetricDefinitions"
          (fun v -> jmespath_of_metric_definition_list v)
          x.metric_definitions;
        Smaws_Lib.Waiter.Convert.required "TrainingInputMode"
          (jmespath_of_training_input_mode x.training_input_mode);
        Smaws_Lib.Waiter.Convert.optional "AlgorithmName"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.algorithm_name;
        Smaws_Lib.Waiter.Convert.optional "TrainingImage"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.training_image;
      ]

  and jmespath_of_training_image_config (x : training_image_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "TrainingRepositoryAuthConfig"
          (fun v -> jmespath_of_training_repository_auth_config v)
          x.training_repository_auth_config;
        Smaws_Lib.Waiter.Convert.required "TrainingRepositoryAccessMode"
          (jmespath_of_training_repository_access_mode x.training_repository_access_mode);
      ]

  and jmespath_of_training_repository_auth_config (x : training_repository_auth_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "TrainingRepositoryCredentialsProviderArn"
          (Smaws_Lib.Jmespath.String x.training_repository_credentials_provider_arn);
      ]

  and jmespath_of_training_repository_access_mode (x : training_repository_access_mode) =
    Smaws_Lib.Jmespath.String
      (match x with VPC -> "Vpc" | PLATFORM -> "Platform" | Unknown_value v -> v)

  and jmespath_of_training_container_arguments (x : training_container_arguments) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_training_container_entrypoint (x : training_container_entrypoint) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_metric_definition_list (x : metric_definition_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_metric_definition v) x)

  and jmespath_of_metric_definition (x : metric_definition) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "Regex" (Smaws_Lib.Jmespath.String x.regex);
        Smaws_Lib.Waiter.Convert.required "Name" (Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_hyper_parameters (x : hyper_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_training_job_status (x : training_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETING -> "Deleting"
      | STOPPED -> "Stopped"
      | STOPPING -> "Stopping"
      | FAILED -> "Failed"
      | COMPLETED -> "Completed"
      | IN_PROGRESS -> "InProgress"
      | Unknown_value v -> v)

  and jmespath_of_model_artifacts (x : model_artifacts) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "S3ModelArtifacts"
          (Smaws_Lib.Jmespath.String x.s3_model_artifacts);
      ]

  and jmespath_of_describe_transform_job_response (x : describe_transform_job_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "ExperimentConfig"
          (fun v -> jmespath_of_experiment_config v)
          x.experiment_config;
        Smaws_Lib.Waiter.Convert.optional "DataProcessing"
          (fun v -> jmespath_of_data_processing v)
          x.data_processing;
        Smaws_Lib.Waiter.Convert.optional "AutoMLJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.auto_ml_job_arn;
        Smaws_Lib.Waiter.Convert.optional "LabelingJobArn"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.labeling_job_arn;
        Smaws_Lib.Waiter.Convert.optional "TransformEndTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.transform_end_time;
        Smaws_Lib.Waiter.Convert.optional "TransformStartTime"
          (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
          x.transform_start_time;
        Smaws_Lib.Waiter.Convert.required "CreationTime"
          (Smaws_Lib.Waiter.Convert.of_timestamp x.creation_time);
        Smaws_Lib.Waiter.Convert.required "TransformResources"
          (jmespath_of_transform_resources x.transform_resources);
        Smaws_Lib.Waiter.Convert.optional "DataCaptureConfig"
          (fun v -> jmespath_of_batch_data_capture_config v)
          x.data_capture_config;
        Smaws_Lib.Waiter.Convert.optional "TransformOutput"
          (fun v -> jmespath_of_transform_output v)
          x.transform_output;
        Smaws_Lib.Waiter.Convert.required "TransformInput"
          (jmespath_of_transform_input x.transform_input);
        Smaws_Lib.Waiter.Convert.optional "Environment"
          (fun v -> jmespath_of_transform_environment_map v)
          x.environment;
        Smaws_Lib.Waiter.Convert.optional "BatchStrategy"
          (fun v -> jmespath_of_batch_strategy v)
          x.batch_strategy;
        Smaws_Lib.Waiter.Convert.optional "MaxPayloadInMB"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_payload_in_m_b;
        Smaws_Lib.Waiter.Convert.optional "ModelClientConfig"
          (fun v -> jmespath_of_model_client_config v)
          x.model_client_config;
        Smaws_Lib.Waiter.Convert.optional "MaxConcurrentTransforms"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.max_concurrent_transforms;
        Smaws_Lib.Waiter.Convert.required "ModelName" (Smaws_Lib.Jmespath.String x.model_name);
        Smaws_Lib.Waiter.Convert.optional "FailureReason"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.failure_reason;
        Smaws_Lib.Waiter.Convert.required "TransformJobStatus"
          (jmespath_of_transform_job_status x.transform_job_status);
        Smaws_Lib.Waiter.Convert.required "TransformJobArn"
          (Smaws_Lib.Jmespath.String x.transform_job_arn);
        Smaws_Lib.Waiter.Convert.required "TransformJobName"
          (Smaws_Lib.Jmespath.String x.transform_job_name);
      ]

  and jmespath_of_data_processing (x : data_processing) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "JoinSource"
          (fun v -> jmespath_of_join_source v)
          x.join_source;
        Smaws_Lib.Waiter.Convert.optional "OutputFilter"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.output_filter;
        Smaws_Lib.Waiter.Convert.optional "InputFilter"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.input_filter;
      ]

  and jmespath_of_join_source (x : join_source) =
    Smaws_Lib.Jmespath.String
      (match x with NONE -> "None" | INPUT -> "Input" | Unknown_value v -> v)

  and jmespath_of_transform_resources (x : transform_resources) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "TransformAmiVersion"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.transform_ami_version;
        Smaws_Lib.Waiter.Convert.optional "VolumeKmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.volume_kms_key_id;
        Smaws_Lib.Waiter.Convert.required "InstanceCount"
          (Smaws_Lib.Waiter.Convert.of_int x.instance_count);
        Smaws_Lib.Waiter.Convert.required "InstanceType"
          (jmespath_of_transform_instance_type x.instance_type);
      ]

  and jmespath_of_transform_instance_type (x : transform_instance_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ML_G6_48XLARGE -> "ml.g6.48xlarge"
      | ML_G6_24XLARGE -> "ml.g6.24xlarge"
      | ML_G6_16XLARGE -> "ml.g6.16xlarge"
      | ML_G6_12XLARGE -> "ml.g6.12xlarge"
      | ML_G6_8XLARGE -> "ml.g6.8xlarge"
      | ML_G6_4XLARGE -> "ml.g6.4xlarge"
      | ML_G6_2XLARGE -> "ml.g6.2xlarge"
      | ML_G6_XLARGE -> "ml.g6.xlarge"
      | ML_INF2_48XLARGE -> "ml.inf2.48xlarge"
      | ML_INF2_24XLARGE -> "ml.inf2.24xlarge"
      | ML_INF2_8XLARGE -> "ml.inf2.8xlarge"
      | ML_INF2_XLARGE -> "ml.inf2.xlarge"
      | ML_TRN1_32XLARGE -> "ml.trn1.32xlarge"
      | ML_TRN1_2XLARGE -> "ml.trn1.2xlarge"
      | ML_G5_48XLARGE -> "ml.g5.48xlarge"
      | ML_G5_24XLARGE -> "ml.g5.24xlarge"
      | ML_G5_16XLARGE -> "ml.g5.16xlarge"
      | ML_G5_12XLARGE -> "ml.g5.12xlarge"
      | ML_G5_8XLARGE -> "ml.g5.8xlarge"
      | ML_G5_4XLARGE -> "ml.g5.4xlarge"
      | ML_G5_2XLARGE -> "ml.g5.2xlarge"
      | ML_G5_XLARGE -> "ml.g5.xlarge"
      | ML_G4DN_16XLARGE -> "ml.g4dn.16xlarge"
      | ML_G4DN_12XLARGE -> "ml.g4dn.12xlarge"
      | ML_G4DN_8XLARGE -> "ml.g4dn.8xlarge"
      | ML_G4DN_4XLARGE -> "ml.g4dn.4xlarge"
      | ML_G4DN_2XLARGE -> "ml.g4dn.2xlarge"
      | ML_G4DN_XLARGE -> "ml.g4dn.xlarge"
      | ML_R7I_48XLARGE -> "ml.r7i.48xlarge"
      | ML_R7I_24XLARGE -> "ml.r7i.24xlarge"
      | ML_R7I_16XLARGE -> "ml.r7i.16xlarge"
      | ML_R7I_12XLARGE -> "ml.r7i.12xlarge"
      | ML_R7I_8XLARGE -> "ml.r7i.8xlarge"
      | ML_R7I_4XLARGE -> "ml.r7i.4xlarge"
      | ML_R7I_2XLARGE -> "ml.r7i.2xlarge"
      | ML_R7I_XLARGE -> "ml.r7i.xlarge"
      | ML_R7I_LARGE -> "ml.r7i.large"
      | ML_C7I_48XLARGE -> "ml.c7i.48xlarge"
      | ML_C7I_24XLARGE -> "ml.c7i.24xlarge"
      | ML_C7I_16XLARGE -> "ml.c7i.16xlarge"
      | ML_C7I_12XLARGE -> "ml.c7i.12xlarge"
      | ML_C7I_8XLARGE -> "ml.c7i.8xlarge"
      | ML_C7I_4XLARGE -> "ml.c7i.4xlarge"
      | ML_C7I_2XLARGE -> "ml.c7i.2xlarge"
      | ML_C7I_XLARGE -> "ml.c7i.xlarge"
      | ML_C7I_LARGE -> "ml.c7i.large"
      | ML_M7I_48XLARGE -> "ml.m7i.48xlarge"
      | ML_M7I_24XLARGE -> "ml.m7i.24xlarge"
      | ML_M7I_16XLARGE -> "ml.m7i.16xlarge"
      | ML_M7I_12XLARGE -> "ml.m7i.12xlarge"
      | ML_M7I_8XLARGE -> "ml.m7i.8xlarge"
      | ML_M7I_4XLARGE -> "ml.m7i.4xlarge"
      | ML_M7I_2XLARGE -> "ml.m7i.2xlarge"
      | ML_M7I_XLARGE -> "ml.m7i.xlarge"
      | ML_M7I_LARGE -> "ml.m7i.large"
      | ML_R6I_32XLARGE -> "ml.r6i.32xlarge"
      | ML_R6I_24XLARGE -> "ml.r6i.24xlarge"
      | ML_R6I_16XLARGE -> "ml.r6i.16xlarge"
      | ML_R6I_12XLARGE -> "ml.r6i.12xlarge"
      | ML_R6I_8XLARGE -> "ml.r6i.8xlarge"
      | ML_R6I_4XLARGE -> "ml.r6i.4xlarge"
      | ML_R6I_2XLARGE -> "ml.r6i.2xlarge"
      | ML_R6I_XLARGE -> "ml.r6i.xlarge"
      | ML_R6I_LARGE -> "ml.r6i.large"
      | ML_C6I_32XLARGE -> "ml.c6i.32xlarge"
      | ML_C6I_24XLARGE -> "ml.c6i.24xlarge"
      | ML_C6I_16XLARGE -> "ml.c6i.16xlarge"
      | ML_C6I_12XLARGE -> "ml.c6i.12xlarge"
      | ML_C6I_8XLARGE -> "ml.c6i.8xlarge"
      | ML_C6I_4XLARGE -> "ml.c6i.4xlarge"
      | ML_C6I_2XLARGE -> "ml.c6i.2xlarge"
      | ML_C6I_XLARGE -> "ml.c6i.xlarge"
      | ML_C6I_LARGE -> "ml.c6i.large"
      | ML_M6I_32XLARGE -> "ml.m6i.32xlarge"
      | ML_M6I_24XLARGE -> "ml.m6i.24xlarge"
      | ML_M6I_16XLARGE -> "ml.m6i.16xlarge"
      | ML_M6I_12XLARGE -> "ml.m6i.12xlarge"
      | ML_M6I_8XLARGE -> "ml.m6i.8xlarge"
      | ML_M6I_4XLARGE -> "ml.m6i.4xlarge"
      | ML_M6I_2XLARGE -> "ml.m6i.2xlarge"
      | ML_M6I_XLARGE -> "ml.m6i.xlarge"
      | ML_M6I_LARGE -> "ml.m6i.large"
      | ML_M5_24XLARGE -> "ml.m5.24xlarge"
      | ML_M5_12XLARGE -> "ml.m5.12xlarge"
      | ML_M5_4XLARGE -> "ml.m5.4xlarge"
      | ML_M5_2XLARGE -> "ml.m5.2xlarge"
      | ML_M5_XLARGE -> "ml.m5.xlarge"
      | ML_M5_LARGE -> "ml.m5.large"
      | ML_C5_18XLARGE -> "ml.c5.18xlarge"
      | ML_C5_9XLARGE -> "ml.c5.9xlarge"
      | ML_C5_4XLARGE -> "ml.c5.4xlarge"
      | ML_C5_2XLARGE -> "ml.c5.2xlarge"
      | ML_C5_XLARGE -> "ml.c5.xlarge"
      | ML_P3_16XLARGE -> "ml.p3.16xlarge"
      | ML_P3_8XLARGE -> "ml.p3.8xlarge"
      | ML_P3_2XLARGE -> "ml.p3.2xlarge"
      | ML_P2_16XLARGE -> "ml.p2.16xlarge"
      | ML_P2_8XLARGE -> "ml.p2.8xlarge"
      | ML_P2_XLARGE -> "ml.p2.xlarge"
      | ML_C4_8XLARGE -> "ml.c4.8xlarge"
      | ML_C4_4XLARGE -> "ml.c4.4xlarge"
      | ML_C4_2XLARGE -> "ml.c4.2xlarge"
      | ML_C4_XLARGE -> "ml.c4.xlarge"
      | ML_M4_16XLARGE -> "ml.m4.16xlarge"
      | ML_M4_10XLARGE -> "ml.m4.10xlarge"
      | ML_M4_4XLARGE -> "ml.m4.4xlarge"
      | ML_M4_2XLARGE -> "ml.m4.2xlarge"
      | ML_M4_XLARGE -> "ml.m4.xlarge"
      | Unknown_value v -> v)

  and jmespath_of_batch_data_capture_config (x : batch_data_capture_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "GenerateInferenceId"
          (fun v -> Smaws_Lib.Jmespath.Bool v)
          x.generate_inference_id;
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.required "DestinationS3Uri"
          (Smaws_Lib.Jmespath.String x.destination_s3_uri);
      ]

  and jmespath_of_transform_output (x : transform_output) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "KmsKeyId"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.kms_key_id;
        Smaws_Lib.Waiter.Convert.optional "AssembleWith"
          (fun v -> jmespath_of_assembly_type v)
          x.assemble_with;
        Smaws_Lib.Waiter.Convert.optional "Accept" (fun v -> Smaws_Lib.Jmespath.String v) x.accept;
        Smaws_Lib.Waiter.Convert.required "S3OutputPath"
          (Smaws_Lib.Jmespath.String x.s3_output_path);
      ]

  and jmespath_of_assembly_type (x : assembly_type) =
    Smaws_Lib.Jmespath.String
      (match x with LINE -> "Line" | NONE -> "None" | Unknown_value v -> v)

  and jmespath_of_transform_input (x : transform_input) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "SplitType"
          (fun v -> jmespath_of_split_type v)
          x.split_type;
        Smaws_Lib.Waiter.Convert.optional "CompressionType"
          (fun v -> jmespath_of_compression_type v)
          x.compression_type;
        Smaws_Lib.Waiter.Convert.optional "ContentType"
          (fun v -> Smaws_Lib.Jmespath.String v)
          x.content_type;
        Smaws_Lib.Waiter.Convert.required "DataSource"
          (jmespath_of_transform_data_source x.data_source);
      ]

  and jmespath_of_split_type (x : split_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TFRECORD -> "TFRecord"
      | RECORDIO -> "RecordIO"
      | LINE -> "Line"
      | NONE -> "None"
      | Unknown_value v -> v)

  and jmespath_of_transform_data_source (x : transform_data_source) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "S3DataSource"
          (jmespath_of_transform_s3_data_source x.s3_data_source);
      ]

  and jmespath_of_transform_s3_data_source (x : transform_s3_data_source) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.required "S3Uri" (Smaws_Lib.Jmespath.String x.s3_uri);
        Smaws_Lib.Waiter.Convert.required "S3DataType" (jmespath_of_s3_data_type x.s3_data_type);
      ]

  and jmespath_of_transform_environment_map (x : transform_environment_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_batch_strategy (x : batch_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SINGLE_RECORD -> "SingleRecord"
      | MULTI_RECORD -> "MultiRecord"
      | Unknown_value v -> v)

  and jmespath_of_model_client_config (x : model_client_config) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "InvocationsMaxRetries"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.invocations_max_retries;
        Smaws_Lib.Waiter.Convert.optional "InvocationsTimeoutInSeconds"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.invocations_timeout_in_seconds;
      ]

  and jmespath_of_transform_job_status (x : transform_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STOPPED -> "Stopped"
      | STOPPING -> "Stopping"
      | FAILED -> "Failed"
      | COMPLETED -> "Completed"
      | IN_PROGRESS -> "InProgress"
      | Unknown_value v -> v)

  let endpoint_deleted =
    {
      Smaws_Lib.Waiter.name = "EndpointDeleted";
      operation = DescribeEndpoint.operation;
      to_jmespath = jmespath_of_describe_endpoint_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "EndpointStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_endpoint_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait endpoint_deleted input

  let endpoint_in_service =
    {
      Smaws_Lib.Waiter.name = "EndpointInService";
      operation = DescribeEndpoint.operation;
      to_jmespath = jmespath_of_describe_endpoint_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "EndpointStatus";
                  expected = "InService";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "EndpointStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 30.;
      max_delay = 3600.;
    }

  let wait_until_endpoint_in_service context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait endpoint_in_service input

  let image_created =
    {
      Smaws_Lib.Waiter.name = "ImageCreated";
      operation = DescribeImage.operation;
      to_jmespath = jmespath_of_describe_image_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageStatus";
                  expected = "CREATED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageStatus";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_image_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_created input

  let image_deleted =
    {
      Smaws_Lib.Waiter.name = "ImageDeleted";
      operation = DescribeImage.operation;
      to_jmespath = jmespath_of_describe_image_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_image_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_deleted input

  let image_updated =
    {
      Smaws_Lib.Waiter.name = "ImageUpdated";
      operation = DescribeImage.operation;
      to_jmespath = jmespath_of_describe_image_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageStatus";
                  expected = "CREATED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageStatus";
                  expected = "UPDATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_image_updated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_updated input

  let image_version_created =
    {
      Smaws_Lib.Waiter.name = "ImageVersionCreated";
      operation = DescribeImageVersion.operation;
      to_jmespath = jmespath_of_describe_image_version_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageVersionStatus";
                  expected = "CREATED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageVersionStatus";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_image_version_created context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_version_created input

  let image_version_deleted =
    {
      Smaws_Lib.Waiter.name = "ImageVersionDeleted";
      operation = DescribeImageVersion.operation;
      to_jmespath = jmespath_of_describe_image_version_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImageVersionStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_image_version_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_version_deleted input

  let notebook_instance_deleted =
    {
      Smaws_Lib.Waiter.name = "NotebookInstanceDeleted";
      operation = DescribeNotebookInstance.operation;
      to_jmespath = jmespath_of_describe_notebook_instance_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "NotebookInstanceStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_notebook_instance_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait notebook_instance_deleted input

  let notebook_instance_in_service =
    {
      Smaws_Lib.Waiter.name = "NotebookInstanceInService";
      operation = DescribeNotebookInstance.operation;
      to_jmespath = jmespath_of_describe_notebook_instance_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "NotebookInstanceStatus";
                  expected = "InService";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "NotebookInstanceStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_notebook_instance_in_service context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait notebook_instance_in_service input

  let notebook_instance_stopped =
    {
      Smaws_Lib.Waiter.name = "NotebookInstanceStopped";
      operation = DescribeNotebookInstance.operation;
      to_jmespath = jmespath_of_describe_notebook_instance_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "NotebookInstanceStatus";
                  expected = "Stopped";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "NotebookInstanceStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_notebook_instance_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait notebook_instance_stopped input

  let processing_job_completed_or_stopped =
    {
      Smaws_Lib.Waiter.name = "ProcessingJobCompletedOrStopped";
      operation = DescribeProcessingJob.operation;
      to_jmespath = jmespath_of_describe_processing_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProcessingJobStatus";
                  expected = "Completed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProcessingJobStatus";
                  expected = "Stopped";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProcessingJobStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_processing_job_completed_or_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait processing_job_completed_or_stopped input

  let training_job_completed_or_stopped =
    {
      Smaws_Lib.Waiter.name = "TrainingJobCompletedOrStopped";
      operation = DescribeTrainingJob.operation;
      to_jmespath = jmespath_of_describe_training_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TrainingJobStatus";
                  expected = "Completed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TrainingJobStatus";
                  expected = "Stopped";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TrainingJobStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 120.;
      max_delay = 21600.;
    }

  let wait_until_training_job_completed_or_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait training_job_completed_or_stopped input

  let transform_job_completed_or_stopped =
    {
      Smaws_Lib.Waiter.name = "TransformJobCompletedOrStopped";
      operation = DescribeTransformJob.operation;
      to_jmespath = jmespath_of_describe_transform_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TransformJobStatus";
                  expected = "Completed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TransformJobStatus";
                  expected = "Stopped";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TransformJobStatus";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationException";
          };
        ];
      min_delay = 60.;
      max_delay = 3600.;
    }

  let wait_until_transform_job_completed_or_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait transform_job_completed_or_stopped input
end
