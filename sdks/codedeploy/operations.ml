open Types
open Service_metadata

module AddTagsToOnPremisesInstances = struct
  let error_to_string = function
    | `InstanceLimitExceededException _ -> "com.amazonaws.codedeploy#InstanceLimitExceededException"
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InstanceNotRegisteredException _ -> "com.amazonaws.codedeploy#InstanceNotRegisteredException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | `InvalidTagException _ -> "com.amazonaws.codedeploy#InvalidTagException"
    | `TagLimitExceededException _ -> "com.amazonaws.codedeploy#TagLimitExceededException"
    | `TagRequiredException _ -> "com.amazonaws.codedeploy#TagRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceLimitExceededException" ->
          `InstanceLimitExceededException
            (Json_deserializers.instance_limit_exceeded_exception_of_yojson tree path)
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InstanceNotRegisteredException" ->
          `InstanceNotRegisteredException
            (Json_deserializers.instance_not_registered_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "TagLimitExceededException" ->
          `TagLimitExceededException
            (Json_deserializers.tag_limit_exceeded_exception_of_yojson tree path)
      | _, "TagRequiredException" ->
          `TagRequiredException (Json_deserializers.tag_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_to_on_premises_instances_input) -> [])
      ~input_serializer:(fun (request : add_tags_to_on_premises_instances_input) ->
        Json_serializers.add_tags_to_on_premises_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.AddTagsToOnPremisesInstances" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_on_premises_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_on_premises_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetApplicationRevisions = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidRevisionException _ -> "com.amazonaws.codedeploy#InvalidRevisionException"
    | `RevisionRequiredException _ -> "com.amazonaws.codedeploy#RevisionRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidRevisionException" ->
          `InvalidRevisionException
            (Json_deserializers.invalid_revision_exception_of_yojson tree path)
      | _, "RevisionRequiredException" ->
          `RevisionRequiredException
            (Json_deserializers.revision_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_application_revisions_input) -> [])
      ~input_serializer:(fun (request : batch_get_application_revisions_input) ->
        Json_serializers.batch_get_application_revisions_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetApplicationRevisions" ~service
      ~output_deserializer:Json_deserializers.batch_get_application_revisions_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_application_revisions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_application_revisions_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetApplications = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_applications_input) -> [])
      ~input_serializer:(fun (request : batch_get_applications_input) ->
        Json_serializers.batch_get_applications_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetApplications" ~service
      ~output_deserializer:Json_deserializers.batch_get_applications_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_applications_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_applications_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDeploymentGroups = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_deployment_groups_input) -> [])
      ~input_serializer:(fun (request : batch_get_deployment_groups_input) ->
        Json_serializers.batch_get_deployment_groups_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetDeploymentGroups" ~service
      ~output_deserializer:Json_deserializers.batch_get_deployment_groups_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_deployment_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_deployment_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDeploymentInstances = struct
  let error_to_string = function
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InstanceIdRequiredException _ -> "com.amazonaws.codedeploy#InstanceIdRequiredException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InstanceIdRequiredException" ->
          `InstanceIdRequiredException
            (Json_deserializers.instance_id_required_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_deployment_instances_input) -> [])
      ~input_serializer:(fun (request : batch_get_deployment_instances_input) ->
        Json_serializers.batch_get_deployment_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetDeploymentInstances" ~service
      ~output_deserializer:Json_deserializers.batch_get_deployment_instances_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_deployment_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_deployment_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDeployments = struct
  let error_to_string = function
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_deployments_input) -> [])
      ~input_serializer:(fun (request : batch_get_deployments_input) ->
        Json_serializers.batch_get_deployments_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetDeployments" ~service
      ~output_deserializer:Json_deserializers.batch_get_deployments_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_deployments_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_deployments_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDeploymentTargets = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentNotStartedException _ -> "com.amazonaws.codedeploy#DeploymentNotStartedException"
    | `DeploymentTargetDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentTargetDoesNotExistException"
    | `DeploymentTargetIdRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentTargetIdRequiredException"
    | `DeploymentTargetListSizeExceededException _ ->
        "com.amazonaws.codedeploy#DeploymentTargetListSizeExceededException"
    | `InstanceDoesNotExistException _ -> "com.amazonaws.codedeploy#InstanceDoesNotExistException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidDeploymentTargetIdException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentTargetIdException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentNotStartedException" ->
          `DeploymentNotStartedException
            (Json_deserializers.deployment_not_started_exception_of_yojson tree path)
      | _, "DeploymentTargetDoesNotExistException" ->
          `DeploymentTargetDoesNotExistException
            (Json_deserializers.deployment_target_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentTargetIdRequiredException" ->
          `DeploymentTargetIdRequiredException
            (Json_deserializers.deployment_target_id_required_exception_of_yojson tree path)
      | _, "DeploymentTargetListSizeExceededException" ->
          `DeploymentTargetListSizeExceededException
            (Json_deserializers.deployment_target_list_size_exceeded_exception_of_yojson tree path)
      | _, "InstanceDoesNotExistException" ->
          `InstanceDoesNotExistException
            (Json_deserializers.instance_does_not_exist_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidDeploymentTargetIdException" ->
          `InvalidDeploymentTargetIdException
            (Json_deserializers.invalid_deployment_target_id_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_deployment_targets_input) -> [])
      ~input_serializer:(fun (request : batch_get_deployment_targets_input) ->
        Json_serializers.batch_get_deployment_targets_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetDeploymentTargets" ~service
      ~output_deserializer:Json_deserializers.batch_get_deployment_targets_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_deployment_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_deployment_targets_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetOnPremisesInstances = struct
  let error_to_string = function
    | `BatchLimitExceededException _ -> "com.amazonaws.codedeploy#BatchLimitExceededException"
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchLimitExceededException" ->
          `BatchLimitExceededException
            (Json_deserializers.batch_limit_exceeded_exception_of_yojson tree path)
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_on_premises_instances_input) -> [])
      ~input_serializer:(fun (request : batch_get_on_premises_instances_input) ->
        Json_serializers.batch_get_on_premises_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.BatchGetOnPremisesInstances" ~service
      ~output_deserializer:Json_deserializers.batch_get_on_premises_instances_output_of_yojson
      ~error_deserializer

  let request context (request : batch_get_on_premises_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_on_premises_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module ContinueDeployment = struct
  let error_to_string = function
    | `DeploymentAlreadyCompletedException _ ->
        "com.amazonaws.codedeploy#DeploymentAlreadyCompletedException"
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentIsNotInReadyStateException _ ->
        "com.amazonaws.codedeploy#DeploymentIsNotInReadyStateException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidDeploymentStatusException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentStatusException"
    | `InvalidDeploymentWaitTypeException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentWaitTypeException"
    | `UnsupportedActionForDeploymentTypeException _ ->
        "com.amazonaws.codedeploy#UnsupportedActionForDeploymentTypeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentAlreadyCompletedException" ->
          `DeploymentAlreadyCompletedException
            (Json_deserializers.deployment_already_completed_exception_of_yojson tree path)
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentIsNotInReadyStateException" ->
          `DeploymentIsNotInReadyStateException
            (Json_deserializers.deployment_is_not_in_ready_state_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidDeploymentStatusException" ->
          `InvalidDeploymentStatusException
            (Json_deserializers.invalid_deployment_status_exception_of_yojson tree path)
      | _, "InvalidDeploymentWaitTypeException" ->
          `InvalidDeploymentWaitTypeException
            (Json_deserializers.invalid_deployment_wait_type_exception_of_yojson tree path)
      | _, "UnsupportedActionForDeploymentTypeException" ->
          `UnsupportedActionForDeploymentTypeException
            (Json_deserializers.unsupported_action_for_deployment_type_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : continue_deployment_input) -> [])
      ~input_serializer:(fun (request : continue_deployment_input) ->
        Json_serializers.continue_deployment_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ContinueDeployment" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : continue_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : continue_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
  let error_to_string = function
    | `ApplicationAlreadyExistsException _ ->
        "com.amazonaws.codedeploy#ApplicationAlreadyExistsException"
    | `ApplicationLimitExceededException _ ->
        "com.amazonaws.codedeploy#ApplicationLimitExceededException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidTagsToAddException _ -> "com.amazonaws.codedeploy#InvalidTagsToAddException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationAlreadyExistsException" ->
          `ApplicationAlreadyExistsException
            (Json_deserializers.application_already_exists_exception_of_yojson tree path)
      | _, "ApplicationLimitExceededException" ->
          `ApplicationLimitExceededException
            (Json_deserializers.application_limit_exceeded_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidTagsToAddException" ->
          `InvalidTagsToAddException
            (Json_deserializers.invalid_tags_to_add_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_input) -> [])
      ~input_serializer:(fun (request : create_application_input) ->
        Json_serializers.create_application_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.CreateApplication" ~service
      ~output_deserializer:Json_deserializers.create_application_output_of_yojson
      ~error_deserializer

  let request context (request : create_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDeployment = struct
  let error_to_string = function
    | `AlarmsLimitExceededException _ -> "com.amazonaws.codedeploy#AlarmsLimitExceededException"
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `DeploymentLimitExceededException _ ->
        "com.amazonaws.codedeploy#DeploymentLimitExceededException"
    | `DescriptionTooLongException _ -> "com.amazonaws.codedeploy#DescriptionTooLongException"
    | `InvalidAlarmConfigException _ -> "com.amazonaws.codedeploy#InvalidAlarmConfigException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidAutoRollbackConfigException _ ->
        "com.amazonaws.codedeploy#InvalidAutoRollbackConfigException"
    | `InvalidAutoScalingGroupException _ ->
        "com.amazonaws.codedeploy#InvalidAutoScalingGroupException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | `InvalidFileExistsBehaviorException _ ->
        "com.amazonaws.codedeploy#InvalidFileExistsBehaviorException"
    | `InvalidGitHubAccountTokenException _ ->
        "com.amazonaws.codedeploy#InvalidGitHubAccountTokenException"
    | `InvalidIgnoreApplicationStopFailuresValueException _ ->
        "com.amazonaws.codedeploy#InvalidIgnoreApplicationStopFailuresValueException"
    | `InvalidLoadBalancerInfoException _ ->
        "com.amazonaws.codedeploy#InvalidLoadBalancerInfoException"
    | `InvalidRevisionException _ -> "com.amazonaws.codedeploy#InvalidRevisionException"
    | `InvalidRoleException _ -> "com.amazonaws.codedeploy#InvalidRoleException"
    | `InvalidTargetInstancesException _ ->
        "com.amazonaws.codedeploy#InvalidTargetInstancesException"
    | `InvalidTrafficRoutingConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidTrafficRoutingConfigurationException"
    | `InvalidUpdateOutdatedInstancesOnlyValueException _ ->
        "com.amazonaws.codedeploy#InvalidUpdateOutdatedInstancesOnlyValueException"
    | `RevisionDoesNotExistException _ -> "com.amazonaws.codedeploy#RevisionDoesNotExistException"
    | `RevisionRequiredException _ -> "com.amazonaws.codedeploy#RevisionRequiredException"
    | `ThrottlingException _ -> "com.amazonaws.codedeploy#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlarmsLimitExceededException" ->
          `AlarmsLimitExceededException
            (Json_deserializers.alarms_limit_exceeded_exception_of_yojson tree path)
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "DeploymentLimitExceededException" ->
          `DeploymentLimitExceededException
            (Json_deserializers.deployment_limit_exceeded_exception_of_yojson tree path)
      | _, "DescriptionTooLongException" ->
          `DescriptionTooLongException
            (Json_deserializers.description_too_long_exception_of_yojson tree path)
      | _, "InvalidAlarmConfigException" ->
          `InvalidAlarmConfigException
            (Json_deserializers.invalid_alarm_config_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidAutoRollbackConfigException" ->
          `InvalidAutoRollbackConfigException
            (Json_deserializers.invalid_auto_rollback_config_exception_of_yojson tree path)
      | _, "InvalidAutoScalingGroupException" ->
          `InvalidAutoScalingGroupException
            (Json_deserializers.invalid_auto_scaling_group_exception_of_yojson tree path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _, "InvalidFileExistsBehaviorException" ->
          `InvalidFileExistsBehaviorException
            (Json_deserializers.invalid_file_exists_behavior_exception_of_yojson tree path)
      | _, "InvalidGitHubAccountTokenException" ->
          `InvalidGitHubAccountTokenException
            (Json_deserializers.invalid_git_hub_account_token_exception_of_yojson tree path)
      | _, "InvalidIgnoreApplicationStopFailuresValueException" ->
          `InvalidIgnoreApplicationStopFailuresValueException
            (Json_deserializers.invalid_ignore_application_stop_failures_value_exception_of_yojson
               tree path)
      | _, "InvalidLoadBalancerInfoException" ->
          `InvalidLoadBalancerInfoException
            (Json_deserializers.invalid_load_balancer_info_exception_of_yojson tree path)
      | _, "InvalidRevisionException" ->
          `InvalidRevisionException
            (Json_deserializers.invalid_revision_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _, "InvalidTargetInstancesException" ->
          `InvalidTargetInstancesException
            (Json_deserializers.invalid_target_instances_exception_of_yojson tree path)
      | _, "InvalidTrafficRoutingConfigurationException" ->
          `InvalidTrafficRoutingConfigurationException
            (Json_deserializers.invalid_traffic_routing_configuration_exception_of_yojson tree path)
      | _, "InvalidUpdateOutdatedInstancesOnlyValueException" ->
          `InvalidUpdateOutdatedInstancesOnlyValueException
            (Json_deserializers.invalid_update_outdated_instances_only_value_exception_of_yojson
               tree path)
      | _, "RevisionDoesNotExistException" ->
          `RevisionDoesNotExistException
            (Json_deserializers.revision_does_not_exist_exception_of_yojson tree path)
      | _, "RevisionRequiredException" ->
          `RevisionRequiredException
            (Json_deserializers.revision_required_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_deployment_input) -> [])
      ~input_serializer:(fun (request : create_deployment_input) ->
        Json_serializers.create_deployment_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.CreateDeployment" ~service
      ~output_deserializer:Json_deserializers.create_deployment_output_of_yojson ~error_deserializer

  let request context (request : create_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDeploymentConfig = struct
  let error_to_string = function
    | `DeploymentConfigAlreadyExistsException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigAlreadyExistsException"
    | `DeploymentConfigLimitExceededException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigLimitExceededException"
    | `DeploymentConfigNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigNameRequiredException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | `InvalidMinimumHealthyHostValueException _ ->
        "com.amazonaws.codedeploy#InvalidMinimumHealthyHostValueException"
    | `InvalidTrafficRoutingConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidTrafficRoutingConfigurationException"
    | `InvalidZonalDeploymentConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidZonalDeploymentConfigurationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentConfigAlreadyExistsException" ->
          `DeploymentConfigAlreadyExistsException
            (Json_deserializers.deployment_config_already_exists_exception_of_yojson tree path)
      | _, "DeploymentConfigLimitExceededException" ->
          `DeploymentConfigLimitExceededException
            (Json_deserializers.deployment_config_limit_exceeded_exception_of_yojson tree path)
      | _, "DeploymentConfigNameRequiredException" ->
          `DeploymentConfigNameRequiredException
            (Json_deserializers.deployment_config_name_required_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _, "InvalidMinimumHealthyHostValueException" ->
          `InvalidMinimumHealthyHostValueException
            (Json_deserializers.invalid_minimum_healthy_host_value_exception_of_yojson tree path)
      | _, "InvalidTrafficRoutingConfigurationException" ->
          `InvalidTrafficRoutingConfigurationException
            (Json_deserializers.invalid_traffic_routing_configuration_exception_of_yojson tree path)
      | _, "InvalidZonalDeploymentConfigurationException" ->
          `InvalidZonalDeploymentConfigurationException
            (Json_deserializers.invalid_zonal_deployment_configuration_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_deployment_config_input) -> [])
      ~input_serializer:(fun (request : create_deployment_config_input) ->
        Json_serializers.create_deployment_config_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.CreateDeploymentConfig" ~service
      ~output_deserializer:Json_deserializers.create_deployment_config_output_of_yojson
      ~error_deserializer

  let request context (request : create_deployment_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_deployment_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDeploymentGroup = struct
  let error_to_string = function
    | `AlarmsLimitExceededException _ -> "com.amazonaws.codedeploy#AlarmsLimitExceededException"
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupAlreadyExistsException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupAlreadyExistsException"
    | `DeploymentGroupLimitExceededException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupLimitExceededException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `ECSServiceMappingLimitExceededException _ ->
        "com.amazonaws.codedeploy#ECSServiceMappingLimitExceededException"
    | `InvalidAlarmConfigException _ -> "com.amazonaws.codedeploy#InvalidAlarmConfigException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidAutoRollbackConfigException _ ->
        "com.amazonaws.codedeploy#InvalidAutoRollbackConfigException"
    | `InvalidAutoScalingGroupException _ ->
        "com.amazonaws.codedeploy#InvalidAutoScalingGroupException"
    | `InvalidBlueGreenDeploymentConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidBlueGreenDeploymentConfigurationException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | `InvalidDeploymentStyleException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentStyleException"
    | `InvalidEC2TagCombinationException _ ->
        "com.amazonaws.codedeploy#InvalidEC2TagCombinationException"
    | `InvalidEC2TagException _ -> "com.amazonaws.codedeploy#InvalidEC2TagException"
    | `InvalidECSServiceException _ -> "com.amazonaws.codedeploy#InvalidECSServiceException"
    | `InvalidInputException _ -> "com.amazonaws.codedeploy#InvalidInputException"
    | `InvalidLoadBalancerInfoException _ ->
        "com.amazonaws.codedeploy#InvalidLoadBalancerInfoException"
    | `InvalidOnPremisesTagCombinationException _ ->
        "com.amazonaws.codedeploy#InvalidOnPremisesTagCombinationException"
    | `InvalidRoleException _ -> "com.amazonaws.codedeploy#InvalidRoleException"
    | `InvalidTagException _ -> "com.amazonaws.codedeploy#InvalidTagException"
    | `InvalidTagsToAddException _ -> "com.amazonaws.codedeploy#InvalidTagsToAddException"
    | `InvalidTargetGroupPairException _ ->
        "com.amazonaws.codedeploy#InvalidTargetGroupPairException"
    | `InvalidTrafficRoutingConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidTrafficRoutingConfigurationException"
    | `InvalidTriggerConfigException _ -> "com.amazonaws.codedeploy#InvalidTriggerConfigException"
    | `LifecycleHookLimitExceededException _ ->
        "com.amazonaws.codedeploy#LifecycleHookLimitExceededException"
    | `RoleRequiredException _ -> "com.amazonaws.codedeploy#RoleRequiredException"
    | `TagSetListLimitExceededException _ ->
        "com.amazonaws.codedeploy#TagSetListLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.codedeploy#ThrottlingException"
    | `TriggerTargetsLimitExceededException _ ->
        "com.amazonaws.codedeploy#TriggerTargetsLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlarmsLimitExceededException" ->
          `AlarmsLimitExceededException
            (Json_deserializers.alarms_limit_exceeded_exception_of_yojson tree path)
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupAlreadyExistsException" ->
          `DeploymentGroupAlreadyExistsException
            (Json_deserializers.deployment_group_already_exists_exception_of_yojson tree path)
      | _, "DeploymentGroupLimitExceededException" ->
          `DeploymentGroupLimitExceededException
            (Json_deserializers.deployment_group_limit_exceeded_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "ECSServiceMappingLimitExceededException" ->
          `ECSServiceMappingLimitExceededException
            (Json_deserializers.ecs_service_mapping_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidAlarmConfigException" ->
          `InvalidAlarmConfigException
            (Json_deserializers.invalid_alarm_config_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidAutoRollbackConfigException" ->
          `InvalidAutoRollbackConfigException
            (Json_deserializers.invalid_auto_rollback_config_exception_of_yojson tree path)
      | _, "InvalidAutoScalingGroupException" ->
          `InvalidAutoScalingGroupException
            (Json_deserializers.invalid_auto_scaling_group_exception_of_yojson tree path)
      | _, "InvalidBlueGreenDeploymentConfigurationException" ->
          `InvalidBlueGreenDeploymentConfigurationException
            (Json_deserializers.invalid_blue_green_deployment_configuration_exception_of_yojson tree
               path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentStyleException" ->
          `InvalidDeploymentStyleException
            (Json_deserializers.invalid_deployment_style_exception_of_yojson tree path)
      | _, "InvalidEC2TagCombinationException" ->
          `InvalidEC2TagCombinationException
            (Json_deserializers.invalid_ec2_tag_combination_exception_of_yojson tree path)
      | _, "InvalidEC2TagException" ->
          `InvalidEC2TagException (Json_deserializers.invalid_ec2_tag_exception_of_yojson tree path)
      | _, "InvalidECSServiceException" ->
          `InvalidECSServiceException
            (Json_deserializers.invalid_ecs_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidLoadBalancerInfoException" ->
          `InvalidLoadBalancerInfoException
            (Json_deserializers.invalid_load_balancer_info_exception_of_yojson tree path)
      | _, "InvalidOnPremisesTagCombinationException" ->
          `InvalidOnPremisesTagCombinationException
            (Json_deserializers.invalid_on_premises_tag_combination_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "InvalidTagsToAddException" ->
          `InvalidTagsToAddException
            (Json_deserializers.invalid_tags_to_add_exception_of_yojson tree path)
      | _, "InvalidTargetGroupPairException" ->
          `InvalidTargetGroupPairException
            (Json_deserializers.invalid_target_group_pair_exception_of_yojson tree path)
      | _, "InvalidTrafficRoutingConfigurationException" ->
          `InvalidTrafficRoutingConfigurationException
            (Json_deserializers.invalid_traffic_routing_configuration_exception_of_yojson tree path)
      | _, "InvalidTriggerConfigException" ->
          `InvalidTriggerConfigException
            (Json_deserializers.invalid_trigger_config_exception_of_yojson tree path)
      | _, "LifecycleHookLimitExceededException" ->
          `LifecycleHookLimitExceededException
            (Json_deserializers.lifecycle_hook_limit_exceeded_exception_of_yojson tree path)
      | _, "RoleRequiredException" ->
          `RoleRequiredException (Json_deserializers.role_required_exception_of_yojson tree path)
      | _, "TagSetListLimitExceededException" ->
          `TagSetListLimitExceededException
            (Json_deserializers.tag_set_list_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TriggerTargetsLimitExceededException" ->
          `TriggerTargetsLimitExceededException
            (Json_deserializers.trigger_targets_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_deployment_group_input) -> [])
      ~input_serializer:(fun (request : create_deployment_group_input) ->
        Json_serializers.create_deployment_group_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.CreateDeploymentGroup" ~service
      ~output_deserializer:Json_deserializers.create_deployment_group_output_of_yojson
      ~error_deserializer

  let request context (request : create_deployment_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_deployment_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplication = struct
  let error_to_string = function
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidRoleException _ -> "com.amazonaws.codedeploy#InvalidRoleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_input) -> [])
      ~input_serializer:(fun (request : delete_application_input) ->
        Json_serializers.delete_application_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeleteApplication" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeploymentConfig = struct
  let error_to_string = function
    | `DeploymentConfigInUseException _ -> "com.amazonaws.codedeploy#DeploymentConfigInUseException"
    | `DeploymentConfigNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigNameRequiredException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | `InvalidOperationException _ -> "com.amazonaws.codedeploy#InvalidOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentConfigInUseException" ->
          `DeploymentConfigInUseException
            (Json_deserializers.deployment_config_in_use_exception_of_yojson tree path)
      | _, "DeploymentConfigNameRequiredException" ->
          `DeploymentConfigNameRequiredException
            (Json_deserializers.deployment_config_name_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_deployment_config_input) -> [])
      ~input_serializer:(fun (request : delete_deployment_config_input) ->
        Json_serializers.delete_deployment_config_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeleteDeploymentConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_deployment_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_deployment_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeploymentGroup = struct
  let error_to_string = function
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | `InvalidRoleException _ -> "com.amazonaws.codedeploy#InvalidRoleException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_deployment_group_input) -> [])
      ~input_serializer:(fun (request : delete_deployment_group_input) ->
        Json_serializers.delete_deployment_group_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeleteDeploymentGroup" ~service
      ~output_deserializer:Json_deserializers.delete_deployment_group_output_of_yojson
      ~error_deserializer

  let request context (request : delete_deployment_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_deployment_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGitHubAccountToken = struct
  let error_to_string = function
    | `GitHubAccountTokenDoesNotExistException _ ->
        "com.amazonaws.codedeploy#GitHubAccountTokenDoesNotExistException"
    | `GitHubAccountTokenNameRequiredException _ ->
        "com.amazonaws.codedeploy#GitHubAccountTokenNameRequiredException"
    | `InvalidGitHubAccountTokenNameException _ ->
        "com.amazonaws.codedeploy#InvalidGitHubAccountTokenNameException"
    | `OperationNotSupportedException _ -> "com.amazonaws.codedeploy#OperationNotSupportedException"
    | `ResourceValidationException _ -> "com.amazonaws.codedeploy#ResourceValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GitHubAccountTokenDoesNotExistException" ->
          `GitHubAccountTokenDoesNotExistException
            (Json_deserializers.git_hub_account_token_does_not_exist_exception_of_yojson tree path)
      | _, "GitHubAccountTokenNameRequiredException" ->
          `GitHubAccountTokenNameRequiredException
            (Json_deserializers.git_hub_account_token_name_required_exception_of_yojson tree path)
      | _, "InvalidGitHubAccountTokenNameException" ->
          `InvalidGitHubAccountTokenNameException
            (Json_deserializers.invalid_git_hub_account_token_name_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceValidationException" ->
          `ResourceValidationException
            (Json_deserializers.resource_validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_git_hub_account_token_input) -> [])
      ~input_serializer:(fun (request : delete_git_hub_account_token_input) ->
        Json_serializers.delete_git_hub_account_token_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeleteGitHubAccountToken" ~service
      ~output_deserializer:Json_deserializers.delete_git_hub_account_token_output_of_yojson
      ~error_deserializer

  let request context (request : delete_git_hub_account_token_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_git_hub_account_token_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcesByExternalId = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resources_by_external_id_input) -> [])
      ~input_serializer:(fun (request : delete_resources_by_external_id_input) ->
        Json_serializers.delete_resources_by_external_id_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeleteResourcesByExternalId" ~service
      ~output_deserializer:Json_deserializers.delete_resources_by_external_id_output_of_yojson
      ~error_deserializer

  let request context (request : delete_resources_by_external_id_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resources_by_external_id_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterOnPremisesInstance = struct
  let error_to_string = function
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_on_premises_instance_input) -> [])
      ~input_serializer:(fun (request : deregister_on_premises_instance_input) ->
        Json_serializers.deregister_on_premises_instance_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.DeregisterOnPremisesInstance" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deregister_on_premises_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_on_premises_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplication = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_input) -> [])
      ~input_serializer:(fun (request : get_application_input) ->
        Json_serializers.get_application_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetApplication" ~service
      ~output_deserializer:Json_deserializers.get_application_output_of_yojson ~error_deserializer

  let request context (request : get_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetApplicationRevision = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidRevisionException _ -> "com.amazonaws.codedeploy#InvalidRevisionException"
    | `RevisionDoesNotExistException _ -> "com.amazonaws.codedeploy#RevisionDoesNotExistException"
    | `RevisionRequiredException _ -> "com.amazonaws.codedeploy#RevisionRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidRevisionException" ->
          `InvalidRevisionException
            (Json_deserializers.invalid_revision_exception_of_yojson tree path)
      | _, "RevisionDoesNotExistException" ->
          `RevisionDoesNotExistException
            (Json_deserializers.revision_does_not_exist_exception_of_yojson tree path)
      | _, "RevisionRequiredException" ->
          `RevisionRequiredException
            (Json_deserializers.revision_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_application_revision_input) -> [])
      ~input_serializer:(fun (request : get_application_revision_input) ->
        Json_serializers.get_application_revision_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetApplicationRevision" ~service
      ~output_deserializer:Json_deserializers.get_application_revision_output_of_yojson
      ~error_deserializer

  let request context (request : get_application_revision_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_application_revision_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeployment = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployment_input) -> [])
      ~input_serializer:(fun (request : get_deployment_input) ->
        Json_serializers.get_deployment_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetDeployment" ~service
      ~output_deserializer:Json_deserializers.get_deployment_output_of_yojson ~error_deserializer

  let request context (request : get_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeploymentConfig = struct
  let error_to_string = function
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentConfigNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigNameRequiredException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentConfigNameRequiredException" ->
          `DeploymentConfigNameRequiredException
            (Json_deserializers.deployment_config_name_required_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployment_config_input) -> [])
      ~input_serializer:(fun (request : get_deployment_config_input) ->
        Json_serializers.get_deployment_config_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetDeploymentConfig" ~service
      ~output_deserializer:Json_deserializers.get_deployment_config_output_of_yojson
      ~error_deserializer

  let request context (request : get_deployment_config_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_config_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeploymentGroup = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployment_group_input) -> [])
      ~input_serializer:(fun (request : get_deployment_group_input) ->
        Json_serializers.get_deployment_group_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetDeploymentGroup" ~service
      ~output_deserializer:Json_deserializers.get_deployment_group_output_of_yojson
      ~error_deserializer

  let request context (request : get_deployment_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeploymentInstance = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InstanceDoesNotExistException _ -> "com.amazonaws.codedeploy#InstanceDoesNotExistException"
    | `InstanceIdRequiredException _ -> "com.amazonaws.codedeploy#InstanceIdRequiredException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InstanceDoesNotExistException" ->
          `InstanceDoesNotExistException
            (Json_deserializers.instance_does_not_exist_exception_of_yojson tree path)
      | _, "InstanceIdRequiredException" ->
          `InstanceIdRequiredException
            (Json_deserializers.instance_id_required_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployment_instance_input) -> [])
      ~input_serializer:(fun (request : get_deployment_instance_input) ->
        Json_serializers.get_deployment_instance_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetDeploymentInstance" ~service
      ~output_deserializer:Json_deserializers.get_deployment_instance_output_of_yojson
      ~error_deserializer

  let request context (request : get_deployment_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeploymentTarget = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentNotStartedException _ -> "com.amazonaws.codedeploy#DeploymentNotStartedException"
    | `DeploymentTargetDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentTargetDoesNotExistException"
    | `DeploymentTargetIdRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentTargetIdRequiredException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidDeploymentTargetIdException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentTargetIdException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentNotStartedException" ->
          `DeploymentNotStartedException
            (Json_deserializers.deployment_not_started_exception_of_yojson tree path)
      | _, "DeploymentTargetDoesNotExistException" ->
          `DeploymentTargetDoesNotExistException
            (Json_deserializers.deployment_target_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentTargetIdRequiredException" ->
          `DeploymentTargetIdRequiredException
            (Json_deserializers.deployment_target_id_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidDeploymentTargetIdException" ->
          `InvalidDeploymentTargetIdException
            (Json_deserializers.invalid_deployment_target_id_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_deployment_target_input) -> [])
      ~input_serializer:(fun (request : get_deployment_target_input) ->
        Json_serializers.get_deployment_target_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetDeploymentTarget" ~service
      ~output_deserializer:Json_deserializers.get_deployment_target_output_of_yojson
      ~error_deserializer

  let request context (request : get_deployment_target_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_deployment_target_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOnPremisesInstance = struct
  let error_to_string = function
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InstanceNotRegisteredException _ -> "com.amazonaws.codedeploy#InstanceNotRegisteredException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InstanceNotRegisteredException" ->
          `InstanceNotRegisteredException
            (Json_deserializers.instance_not_registered_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_on_premises_instance_input) -> [])
      ~input_serializer:(fun (request : get_on_premises_instance_input) ->
        Json_serializers.get_on_premises_instance_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.GetOnPremisesInstance" ~service
      ~output_deserializer:Json_deserializers.get_on_premises_instance_output_of_yojson
      ~error_deserializer

  let request context (request : get_on_premises_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_on_premises_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationRevisions = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `BucketNameFilterRequiredException _ ->
        "com.amazonaws.codedeploy#BucketNameFilterRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidBucketNameFilterException _ ->
        "com.amazonaws.codedeploy#InvalidBucketNameFilterException"
    | `InvalidDeployedStateFilterException _ ->
        "com.amazonaws.codedeploy#InvalidDeployedStateFilterException"
    | `InvalidKeyPrefixFilterException _ ->
        "com.amazonaws.codedeploy#InvalidKeyPrefixFilterException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `InvalidSortByException _ -> "com.amazonaws.codedeploy#InvalidSortByException"
    | `InvalidSortOrderException _ -> "com.amazonaws.codedeploy#InvalidSortOrderException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "BucketNameFilterRequiredException" ->
          `BucketNameFilterRequiredException
            (Json_deserializers.bucket_name_filter_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidBucketNameFilterException" ->
          `InvalidBucketNameFilterException
            (Json_deserializers.invalid_bucket_name_filter_exception_of_yojson tree path)
      | _, "InvalidDeployedStateFilterException" ->
          `InvalidDeployedStateFilterException
            (Json_deserializers.invalid_deployed_state_filter_exception_of_yojson tree path)
      | _, "InvalidKeyPrefixFilterException" ->
          `InvalidKeyPrefixFilterException
            (Json_deserializers.invalid_key_prefix_filter_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidSortByException" ->
          `InvalidSortByException (Json_deserializers.invalid_sort_by_exception_of_yojson tree path)
      | _, "InvalidSortOrderException" ->
          `InvalidSortOrderException
            (Json_deserializers.invalid_sort_order_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_revisions_input) -> [])
      ~input_serializer:(fun (request : list_application_revisions_input) ->
        Json_serializers.list_application_revisions_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListApplicationRevisions" ~service
      ~output_deserializer:Json_deserializers.list_application_revisions_output_of_yojson
      ~error_deserializer

  let request context (request : list_application_revisions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_revisions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_revisions_input)
          (output : list_application_revisions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_revisions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_revisions_output) =
    match output.revisions with Some items -> items | None -> []
end

module ListApplications = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_applications_input) -> [])
      ~input_serializer:(fun (request : list_applications_input) ->
        Json_serializers.list_applications_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListApplications" ~service
      ~output_deserializer:Json_deserializers.list_applications_output_of_yojson ~error_deserializer

  let request context (request : list_applications_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_applications_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_applications_input) (output : list_applications_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_applications_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_applications_output) =
    match output.applications with Some items -> items | None -> []
end

module ListDeploymentConfigs = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deployment_configs_input) -> [])
      ~input_serializer:(fun (request : list_deployment_configs_input) ->
        Json_serializers.list_deployment_configs_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListDeploymentConfigs" ~service
      ~output_deserializer:Json_deserializers.list_deployment_configs_output_of_yojson
      ~error_deserializer

  let request context (request : list_deployment_configs_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployment_configs_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deployment_configs_input) (output : list_deployment_configs_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_deployment_configs_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deployment_configs_output) =
    match output.deployment_configs_list with Some items -> items | None -> []
end

module ListDeploymentGroups = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deployment_groups_input) -> [])
      ~input_serializer:(fun (request : list_deployment_groups_input) ->
        Json_serializers.list_deployment_groups_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListDeploymentGroups" ~service
      ~output_deserializer:Json_deserializers.list_deployment_groups_output_of_yojson
      ~error_deserializer

  let request context (request : list_deployment_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployment_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deployment_groups_input) (output : list_deployment_groups_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_deployment_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deployment_groups_output) =
    match output.deployment_groups with Some items -> items | None -> []
end

module ListDeploymentInstances = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentNotStartedException _ -> "com.amazonaws.codedeploy#DeploymentNotStartedException"
    | `InvalidComputePlatformException _ ->
        "com.amazonaws.codedeploy#InvalidComputePlatformException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidDeploymentInstanceTypeException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentInstanceTypeException"
    | `InvalidInstanceStatusException _ -> "com.amazonaws.codedeploy#InvalidInstanceStatusException"
    | `InvalidInstanceTypeException _ -> "com.amazonaws.codedeploy#InvalidInstanceTypeException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `InvalidTargetFilterNameException _ ->
        "com.amazonaws.codedeploy#InvalidTargetFilterNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentNotStartedException" ->
          `DeploymentNotStartedException
            (Json_deserializers.deployment_not_started_exception_of_yojson tree path)
      | _, "InvalidComputePlatformException" ->
          `InvalidComputePlatformException
            (Json_deserializers.invalid_compute_platform_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidDeploymentInstanceTypeException" ->
          `InvalidDeploymentInstanceTypeException
            (Json_deserializers.invalid_deployment_instance_type_exception_of_yojson tree path)
      | _, "InvalidInstanceStatusException" ->
          `InvalidInstanceStatusException
            (Json_deserializers.invalid_instance_status_exception_of_yojson tree path)
      | _, "InvalidInstanceTypeException" ->
          `InvalidInstanceTypeException
            (Json_deserializers.invalid_instance_type_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidTargetFilterNameException" ->
          `InvalidTargetFilterNameException
            (Json_deserializers.invalid_target_filter_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deployment_instances_input) -> [])
      ~input_serializer:(fun (request : list_deployment_instances_input) ->
        Json_serializers.list_deployment_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListDeploymentInstances" ~service
      ~output_deserializer:Json_deserializers.list_deployment_instances_output_of_yojson
      ~error_deserializer

  let request context (request : list_deployment_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployment_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deployment_instances_input)
          (output : list_deployment_instances_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_deployment_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deployment_instances_output) =
    match output.instances_list with Some items -> items | None -> []
end

module ListDeploymentTargets = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentNotStartedException _ -> "com.amazonaws.codedeploy#DeploymentNotStartedException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidDeploymentInstanceTypeException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentInstanceTypeException"
    | `InvalidInstanceStatusException _ -> "com.amazonaws.codedeploy#InvalidInstanceStatusException"
    | `InvalidInstanceTypeException _ -> "com.amazonaws.codedeploy#InvalidInstanceTypeException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `InvalidTargetFilterNameException _ ->
        "com.amazonaws.codedeploy#InvalidTargetFilterNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentNotStartedException" ->
          `DeploymentNotStartedException
            (Json_deserializers.deployment_not_started_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidDeploymentInstanceTypeException" ->
          `InvalidDeploymentInstanceTypeException
            (Json_deserializers.invalid_deployment_instance_type_exception_of_yojson tree path)
      | _, "InvalidInstanceStatusException" ->
          `InvalidInstanceStatusException
            (Json_deserializers.invalid_instance_status_exception_of_yojson tree path)
      | _, "InvalidInstanceTypeException" ->
          `InvalidInstanceTypeException
            (Json_deserializers.invalid_instance_type_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidTargetFilterNameException" ->
          `InvalidTargetFilterNameException
            (Json_deserializers.invalid_target_filter_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deployment_targets_input) -> [])
      ~input_serializer:(fun (request : list_deployment_targets_input) ->
        Json_serializers.list_deployment_targets_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListDeploymentTargets" ~service
      ~output_deserializer:Json_deserializers.list_deployment_targets_output_of_yojson
      ~error_deserializer

  let request context (request : list_deployment_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployment_targets_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListDeployments = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | `InvalidDeploymentStatusException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentStatusException"
    | `InvalidExternalIdException _ -> "com.amazonaws.codedeploy#InvalidExternalIdException"
    | `InvalidInputException _ -> "com.amazonaws.codedeploy#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `InvalidTimeRangeException _ -> "com.amazonaws.codedeploy#InvalidTimeRangeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentStatusException" ->
          `InvalidDeploymentStatusException
            (Json_deserializers.invalid_deployment_status_exception_of_yojson tree path)
      | _, "InvalidExternalIdException" ->
          `InvalidExternalIdException
            (Json_deserializers.invalid_external_id_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidTimeRangeException" ->
          `InvalidTimeRangeException
            (Json_deserializers.invalid_time_range_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_deployments_input) -> [])
      ~input_serializer:(fun (request : list_deployments_input) ->
        Json_serializers.list_deployments_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListDeployments" ~service
      ~output_deserializer:Json_deserializers.list_deployments_output_of_yojson ~error_deserializer

  let request context (request : list_deployments_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_deployments_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_deployments_input) (output : list_deployments_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_deployments_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_deployments_output) =
    match output.deployments with Some items -> items | None -> []
end

module ListGitHubAccountTokenNames = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `OperationNotSupportedException _ -> "com.amazonaws.codedeploy#OperationNotSupportedException"
    | `ResourceValidationException _ -> "com.amazonaws.codedeploy#ResourceValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "ResourceValidationException" ->
          `ResourceValidationException
            (Json_deserializers.resource_validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_git_hub_account_token_names_input) -> [])
      ~input_serializer:(fun (request : list_git_hub_account_token_names_input) ->
        Json_serializers.list_git_hub_account_token_names_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListGitHubAccountTokenNames" ~service
      ~output_deserializer:Json_deserializers.list_git_hub_account_token_names_output_of_yojson
      ~error_deserializer

  let request context (request : list_git_hub_account_token_names_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_git_hub_account_token_names_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListOnPremisesInstances = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.codedeploy#InvalidNextTokenException"
    | `InvalidRegistrationStatusException _ ->
        "com.amazonaws.codedeploy#InvalidRegistrationStatusException"
    | `InvalidTagFilterException _ -> "com.amazonaws.codedeploy#InvalidTagFilterException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidRegistrationStatusException" ->
          `InvalidRegistrationStatusException
            (Json_deserializers.invalid_registration_status_exception_of_yojson tree path)
      | _, "InvalidTagFilterException" ->
          `InvalidTagFilterException
            (Json_deserializers.invalid_tag_filter_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_on_premises_instances_input) -> [])
      ~input_serializer:(fun (request : list_on_premises_instances_input) ->
        Json_serializers.list_on_premises_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListOnPremisesInstances" ~service
      ~output_deserializer:Json_deserializers.list_on_premises_instances_output_of_yojson
      ~error_deserializer

  let request context (request : list_on_premises_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_on_premises_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ArnNotSupportedException _ -> "com.amazonaws.codedeploy#ArnNotSupportedException"
    | `InvalidArnException _ -> "com.amazonaws.codedeploy#InvalidArnException"
    | `ResourceArnRequiredException _ -> "com.amazonaws.codedeploy#ResourceArnRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ArnNotSupportedException" ->
          `ArnNotSupportedException
            (Json_deserializers.arn_not_supported_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "ResourceArnRequiredException" ->
          `ResourceArnRequiredException
            (Json_deserializers.resource_arn_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutLifecycleEventHookExecutionStatus = struct
  let error_to_string = function
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `InvalidLifecycleEventHookExecutionIdException _ ->
        "com.amazonaws.codedeploy#InvalidLifecycleEventHookExecutionIdException"
    | `InvalidLifecycleEventHookExecutionStatusException _ ->
        "com.amazonaws.codedeploy#InvalidLifecycleEventHookExecutionStatusException"
    | `LifecycleEventAlreadyCompletedException _ ->
        "com.amazonaws.codedeploy#LifecycleEventAlreadyCompletedException"
    | `UnsupportedActionForDeploymentTypeException _ ->
        "com.amazonaws.codedeploy#UnsupportedActionForDeploymentTypeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "InvalidLifecycleEventHookExecutionIdException" ->
          `InvalidLifecycleEventHookExecutionIdException
            (Json_deserializers.invalid_lifecycle_event_hook_execution_id_exception_of_yojson tree
               path)
      | _, "InvalidLifecycleEventHookExecutionStatusException" ->
          `InvalidLifecycleEventHookExecutionStatusException
            (Json_deserializers.invalid_lifecycle_event_hook_execution_status_exception_of_yojson
               tree path)
      | _, "LifecycleEventAlreadyCompletedException" ->
          `LifecycleEventAlreadyCompletedException
            (Json_deserializers.lifecycle_event_already_completed_exception_of_yojson tree path)
      | _, "UnsupportedActionForDeploymentTypeException" ->
          `UnsupportedActionForDeploymentTypeException
            (Json_deserializers.unsupported_action_for_deployment_type_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_lifecycle_event_hook_execution_status_input) -> [])
      ~input_serializer:(fun (request : put_lifecycle_event_hook_execution_status_input) ->
        Json_serializers.put_lifecycle_event_hook_execution_status_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.PutLifecycleEventHookExecutionStatus" ~service
      ~output_deserializer:
        Json_deserializers.put_lifecycle_event_hook_execution_status_output_of_yojson
      ~error_deserializer

  let request context (request : put_lifecycle_event_hook_execution_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_lifecycle_event_hook_execution_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterApplicationRevision = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DescriptionTooLongException _ -> "com.amazonaws.codedeploy#DescriptionTooLongException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidRevisionException _ -> "com.amazonaws.codedeploy#InvalidRevisionException"
    | `RevisionRequiredException _ -> "com.amazonaws.codedeploy#RevisionRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DescriptionTooLongException" ->
          `DescriptionTooLongException
            (Json_deserializers.description_too_long_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidRevisionException" ->
          `InvalidRevisionException
            (Json_deserializers.invalid_revision_exception_of_yojson tree path)
      | _, "RevisionRequiredException" ->
          `RevisionRequiredException
            (Json_deserializers.revision_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_application_revision_input) -> [])
      ~input_serializer:(fun (request : register_application_revision_input) ->
        Json_serializers.register_application_revision_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.RegisterApplicationRevision" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_application_revision_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_application_revision_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterOnPremisesInstance = struct
  let error_to_string = function
    | `IamArnRequiredException _ -> "com.amazonaws.codedeploy#IamArnRequiredException"
    | `IamSessionArnAlreadyRegisteredException _ ->
        "com.amazonaws.codedeploy#IamSessionArnAlreadyRegisteredException"
    | `IamUserArnAlreadyRegisteredException _ ->
        "com.amazonaws.codedeploy#IamUserArnAlreadyRegisteredException"
    | `IamUserArnRequiredException _ -> "com.amazonaws.codedeploy#IamUserArnRequiredException"
    | `InstanceNameAlreadyRegisteredException _ ->
        "com.amazonaws.codedeploy#InstanceNameAlreadyRegisteredException"
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InvalidIamSessionArnException _ -> "com.amazonaws.codedeploy#InvalidIamSessionArnException"
    | `InvalidIamUserArnException _ -> "com.amazonaws.codedeploy#InvalidIamUserArnException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | `MultipleIamArnsProvidedException _ ->
        "com.amazonaws.codedeploy#MultipleIamArnsProvidedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IamArnRequiredException" ->
          `IamArnRequiredException
            (Json_deserializers.iam_arn_required_exception_of_yojson tree path)
      | _, "IamSessionArnAlreadyRegisteredException" ->
          `IamSessionArnAlreadyRegisteredException
            (Json_deserializers.iam_session_arn_already_registered_exception_of_yojson tree path)
      | _, "IamUserArnAlreadyRegisteredException" ->
          `IamUserArnAlreadyRegisteredException
            (Json_deserializers.iam_user_arn_already_registered_exception_of_yojson tree path)
      | _, "IamUserArnRequiredException" ->
          `IamUserArnRequiredException
            (Json_deserializers.iam_user_arn_required_exception_of_yojson tree path)
      | _, "InstanceNameAlreadyRegisteredException" ->
          `InstanceNameAlreadyRegisteredException
            (Json_deserializers.instance_name_already_registered_exception_of_yojson tree path)
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InvalidIamSessionArnException" ->
          `InvalidIamSessionArnException
            (Json_deserializers.invalid_iam_session_arn_exception_of_yojson tree path)
      | _, "InvalidIamUserArnException" ->
          `InvalidIamUserArnException
            (Json_deserializers.invalid_iam_user_arn_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _, "MultipleIamArnsProvidedException" ->
          `MultipleIamArnsProvidedException
            (Json_deserializers.multiple_iam_arns_provided_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_on_premises_instance_input) -> [])
      ~input_serializer:(fun (request : register_on_premises_instance_input) ->
        Json_serializers.register_on_premises_instance_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.RegisterOnPremisesInstance" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_on_premises_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_on_premises_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromOnPremisesInstances = struct
  let error_to_string = function
    | `InstanceLimitExceededException _ -> "com.amazonaws.codedeploy#InstanceLimitExceededException"
    | `InstanceNameRequiredException _ -> "com.amazonaws.codedeploy#InstanceNameRequiredException"
    | `InstanceNotRegisteredException _ -> "com.amazonaws.codedeploy#InstanceNotRegisteredException"
    | `InvalidInstanceNameException _ -> "com.amazonaws.codedeploy#InvalidInstanceNameException"
    | `InvalidTagException _ -> "com.amazonaws.codedeploy#InvalidTagException"
    | `TagLimitExceededException _ -> "com.amazonaws.codedeploy#TagLimitExceededException"
    | `TagRequiredException _ -> "com.amazonaws.codedeploy#TagRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceLimitExceededException" ->
          `InstanceLimitExceededException
            (Json_deserializers.instance_limit_exceeded_exception_of_yojson tree path)
      | _, "InstanceNameRequiredException" ->
          `InstanceNameRequiredException
            (Json_deserializers.instance_name_required_exception_of_yojson tree path)
      | _, "InstanceNotRegisteredException" ->
          `InstanceNotRegisteredException
            (Json_deserializers.instance_not_registered_exception_of_yojson tree path)
      | _, "InvalidInstanceNameException" ->
          `InvalidInstanceNameException
            (Json_deserializers.invalid_instance_name_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "TagLimitExceededException" ->
          `TagLimitExceededException
            (Json_deserializers.tag_limit_exceeded_exception_of_yojson tree path)
      | _, "TagRequiredException" ->
          `TagRequiredException (Json_deserializers.tag_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_tags_from_on_premises_instances_input) -> [])
      ~input_serializer:(fun (request : remove_tags_from_on_premises_instances_input) ->
        Json_serializers.remove_tags_from_on_premises_instances_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.RemoveTagsFromOnPremisesInstances" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_on_premises_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_on_premises_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module SkipWaitTimeForInstanceTermination = struct
  let error_to_string = function
    | `DeploymentAlreadyCompletedException _ ->
        "com.amazonaws.codedeploy#DeploymentAlreadyCompletedException"
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `DeploymentNotStartedException _ -> "com.amazonaws.codedeploy#DeploymentNotStartedException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `UnsupportedActionForDeploymentTypeException _ ->
        "com.amazonaws.codedeploy#UnsupportedActionForDeploymentTypeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentAlreadyCompletedException" ->
          `DeploymentAlreadyCompletedException
            (Json_deserializers.deployment_already_completed_exception_of_yojson tree path)
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "DeploymentNotStartedException" ->
          `DeploymentNotStartedException
            (Json_deserializers.deployment_not_started_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "UnsupportedActionForDeploymentTypeException" ->
          `UnsupportedActionForDeploymentTypeException
            (Json_deserializers.unsupported_action_for_deployment_type_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : skip_wait_time_for_instance_termination_input) -> [])
      ~input_serializer:(fun (request : skip_wait_time_for_instance_termination_input) ->
        Json_serializers.skip_wait_time_for_instance_termination_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.SkipWaitTimeForInstanceTermination" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : skip_wait_time_for_instance_termination_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : skip_wait_time_for_instance_termination_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopDeployment = struct
  let error_to_string = function
    | `DeploymentAlreadyCompletedException _ ->
        "com.amazonaws.codedeploy#DeploymentAlreadyCompletedException"
    | `DeploymentDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentDoesNotExistException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `DeploymentIdRequiredException _ -> "com.amazonaws.codedeploy#DeploymentIdRequiredException"
    | `InvalidDeploymentIdException _ -> "com.amazonaws.codedeploy#InvalidDeploymentIdException"
    | `UnsupportedActionForDeploymentTypeException _ ->
        "com.amazonaws.codedeploy#UnsupportedActionForDeploymentTypeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DeploymentAlreadyCompletedException" ->
          `DeploymentAlreadyCompletedException
            (Json_deserializers.deployment_already_completed_exception_of_yojson tree path)
      | _, "DeploymentDoesNotExistException" ->
          `DeploymentDoesNotExistException
            (Json_deserializers.deployment_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentIdRequiredException" ->
          `DeploymentIdRequiredException
            (Json_deserializers.deployment_id_required_exception_of_yojson tree path)
      | _, "InvalidDeploymentIdException" ->
          `InvalidDeploymentIdException
            (Json_deserializers.invalid_deployment_id_exception_of_yojson tree path)
      | _, "UnsupportedActionForDeploymentTypeException" ->
          `UnsupportedActionForDeploymentTypeException
            (Json_deserializers.unsupported_action_for_deployment_type_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_deployment_input) -> [])
      ~input_serializer:(fun (request : stop_deployment_input) ->
        Json_serializers.stop_deployment_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.StopDeployment" ~service
      ~output_deserializer:Json_deserializers.stop_deployment_output_of_yojson ~error_deserializer

  let request context (request : stop_deployment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_deployment_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ArnNotSupportedException _ -> "com.amazonaws.codedeploy#ArnNotSupportedException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `InvalidArnException _ -> "com.amazonaws.codedeploy#InvalidArnException"
    | `InvalidTagsToAddException _ -> "com.amazonaws.codedeploy#InvalidTagsToAddException"
    | `ResourceArnRequiredException _ -> "com.amazonaws.codedeploy#ResourceArnRequiredException"
    | `TagRequiredException _ -> "com.amazonaws.codedeploy#TagRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ArnNotSupportedException" ->
          `ArnNotSupportedException
            (Json_deserializers.arn_not_supported_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidTagsToAddException" ->
          `InvalidTagsToAddException
            (Json_deserializers.invalid_tags_to_add_exception_of_yojson tree path)
      | _, "ResourceArnRequiredException" ->
          `ResourceArnRequiredException
            (Json_deserializers.resource_arn_required_exception_of_yojson tree path)
      | _, "TagRequiredException" ->
          `TagRequiredException (Json_deserializers.tag_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ArnNotSupportedException _ -> "com.amazonaws.codedeploy#ArnNotSupportedException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `InvalidArnException _ -> "com.amazonaws.codedeploy#InvalidArnException"
    | `InvalidTagsToAddException _ -> "com.amazonaws.codedeploy#InvalidTagsToAddException"
    | `ResourceArnRequiredException _ -> "com.amazonaws.codedeploy#ResourceArnRequiredException"
    | `TagRequiredException _ -> "com.amazonaws.codedeploy#TagRequiredException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ArnNotSupportedException" ->
          `ArnNotSupportedException
            (Json_deserializers.arn_not_supported_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidTagsToAddException" ->
          `InvalidTagsToAddException
            (Json_deserializers.invalid_tags_to_add_exception_of_yojson tree path)
      | _, "ResourceArnRequiredException" ->
          `ResourceArnRequiredException
            (Json_deserializers.resource_arn_required_exception_of_yojson tree path)
      | _, "TagRequiredException" ->
          `TagRequiredException (Json_deserializers.tag_required_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
  let error_to_string = function
    | `ApplicationAlreadyExistsException _ ->
        "com.amazonaws.codedeploy#ApplicationAlreadyExistsException"
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ApplicationAlreadyExistsException" ->
          `ApplicationAlreadyExistsException
            (Json_deserializers.application_already_exists_exception_of_yojson tree path)
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_application_input) -> [])
      ~input_serializer:(fun (request : update_application_input) ->
        Json_serializers.update_application_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.UpdateApplication" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDeploymentGroup = struct
  let error_to_string = function
    | `AlarmsLimitExceededException _ -> "com.amazonaws.codedeploy#AlarmsLimitExceededException"
    | `ApplicationDoesNotExistException _ ->
        "com.amazonaws.codedeploy#ApplicationDoesNotExistException"
    | `ApplicationNameRequiredException _ ->
        "com.amazonaws.codedeploy#ApplicationNameRequiredException"
    | `DeploymentConfigDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentConfigDoesNotExistException"
    | `DeploymentGroupAlreadyExistsException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupAlreadyExistsException"
    | `DeploymentGroupDoesNotExistException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupDoesNotExistException"
    | `DeploymentGroupNameRequiredException _ ->
        "com.amazonaws.codedeploy#DeploymentGroupNameRequiredException"
    | `ECSServiceMappingLimitExceededException _ ->
        "com.amazonaws.codedeploy#ECSServiceMappingLimitExceededException"
    | `InvalidAlarmConfigException _ -> "com.amazonaws.codedeploy#InvalidAlarmConfigException"
    | `InvalidApplicationNameException _ ->
        "com.amazonaws.codedeploy#InvalidApplicationNameException"
    | `InvalidAutoRollbackConfigException _ ->
        "com.amazonaws.codedeploy#InvalidAutoRollbackConfigException"
    | `InvalidAutoScalingGroupException _ ->
        "com.amazonaws.codedeploy#InvalidAutoScalingGroupException"
    | `InvalidBlueGreenDeploymentConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidBlueGreenDeploymentConfigurationException"
    | `InvalidDeploymentConfigNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentConfigNameException"
    | `InvalidDeploymentGroupNameException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentGroupNameException"
    | `InvalidDeploymentStyleException _ ->
        "com.amazonaws.codedeploy#InvalidDeploymentStyleException"
    | `InvalidEC2TagCombinationException _ ->
        "com.amazonaws.codedeploy#InvalidEC2TagCombinationException"
    | `InvalidEC2TagException _ -> "com.amazonaws.codedeploy#InvalidEC2TagException"
    | `InvalidECSServiceException _ -> "com.amazonaws.codedeploy#InvalidECSServiceException"
    | `InvalidInputException _ -> "com.amazonaws.codedeploy#InvalidInputException"
    | `InvalidLoadBalancerInfoException _ ->
        "com.amazonaws.codedeploy#InvalidLoadBalancerInfoException"
    | `InvalidOnPremisesTagCombinationException _ ->
        "com.amazonaws.codedeploy#InvalidOnPremisesTagCombinationException"
    | `InvalidRoleException _ -> "com.amazonaws.codedeploy#InvalidRoleException"
    | `InvalidTagException _ -> "com.amazonaws.codedeploy#InvalidTagException"
    | `InvalidTargetGroupPairException _ ->
        "com.amazonaws.codedeploy#InvalidTargetGroupPairException"
    | `InvalidTrafficRoutingConfigurationException _ ->
        "com.amazonaws.codedeploy#InvalidTrafficRoutingConfigurationException"
    | `InvalidTriggerConfigException _ -> "com.amazonaws.codedeploy#InvalidTriggerConfigException"
    | `LifecycleHookLimitExceededException _ ->
        "com.amazonaws.codedeploy#LifecycleHookLimitExceededException"
    | `TagSetListLimitExceededException _ ->
        "com.amazonaws.codedeploy#TagSetListLimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.codedeploy#ThrottlingException"
    | `TriggerTargetsLimitExceededException _ ->
        "com.amazonaws.codedeploy#TriggerTargetsLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlarmsLimitExceededException" ->
          `AlarmsLimitExceededException
            (Json_deserializers.alarms_limit_exceeded_exception_of_yojson tree path)
      | _, "ApplicationDoesNotExistException" ->
          `ApplicationDoesNotExistException
            (Json_deserializers.application_does_not_exist_exception_of_yojson tree path)
      | _, "ApplicationNameRequiredException" ->
          `ApplicationNameRequiredException
            (Json_deserializers.application_name_required_exception_of_yojson tree path)
      | _, "DeploymentConfigDoesNotExistException" ->
          `DeploymentConfigDoesNotExistException
            (Json_deserializers.deployment_config_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupAlreadyExistsException" ->
          `DeploymentGroupAlreadyExistsException
            (Json_deserializers.deployment_group_already_exists_exception_of_yojson tree path)
      | _, "DeploymentGroupDoesNotExistException" ->
          `DeploymentGroupDoesNotExistException
            (Json_deserializers.deployment_group_does_not_exist_exception_of_yojson tree path)
      | _, "DeploymentGroupNameRequiredException" ->
          `DeploymentGroupNameRequiredException
            (Json_deserializers.deployment_group_name_required_exception_of_yojson tree path)
      | _, "ECSServiceMappingLimitExceededException" ->
          `ECSServiceMappingLimitExceededException
            (Json_deserializers.ecs_service_mapping_limit_exceeded_exception_of_yojson tree path)
      | _, "InvalidAlarmConfigException" ->
          `InvalidAlarmConfigException
            (Json_deserializers.invalid_alarm_config_exception_of_yojson tree path)
      | _, "InvalidApplicationNameException" ->
          `InvalidApplicationNameException
            (Json_deserializers.invalid_application_name_exception_of_yojson tree path)
      | _, "InvalidAutoRollbackConfigException" ->
          `InvalidAutoRollbackConfigException
            (Json_deserializers.invalid_auto_rollback_config_exception_of_yojson tree path)
      | _, "InvalidAutoScalingGroupException" ->
          `InvalidAutoScalingGroupException
            (Json_deserializers.invalid_auto_scaling_group_exception_of_yojson tree path)
      | _, "InvalidBlueGreenDeploymentConfigurationException" ->
          `InvalidBlueGreenDeploymentConfigurationException
            (Json_deserializers.invalid_blue_green_deployment_configuration_exception_of_yojson tree
               path)
      | _, "InvalidDeploymentConfigNameException" ->
          `InvalidDeploymentConfigNameException
            (Json_deserializers.invalid_deployment_config_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentGroupNameException" ->
          `InvalidDeploymentGroupNameException
            (Json_deserializers.invalid_deployment_group_name_exception_of_yojson tree path)
      | _, "InvalidDeploymentStyleException" ->
          `InvalidDeploymentStyleException
            (Json_deserializers.invalid_deployment_style_exception_of_yojson tree path)
      | _, "InvalidEC2TagCombinationException" ->
          `InvalidEC2TagCombinationException
            (Json_deserializers.invalid_ec2_tag_combination_exception_of_yojson tree path)
      | _, "InvalidEC2TagException" ->
          `InvalidEC2TagException (Json_deserializers.invalid_ec2_tag_exception_of_yojson tree path)
      | _, "InvalidECSServiceException" ->
          `InvalidECSServiceException
            (Json_deserializers.invalid_ecs_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidLoadBalancerInfoException" ->
          `InvalidLoadBalancerInfoException
            (Json_deserializers.invalid_load_balancer_info_exception_of_yojson tree path)
      | _, "InvalidOnPremisesTagCombinationException" ->
          `InvalidOnPremisesTagCombinationException
            (Json_deserializers.invalid_on_premises_tag_combination_exception_of_yojson tree path)
      | _, "InvalidRoleException" ->
          `InvalidRoleException (Json_deserializers.invalid_role_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "InvalidTargetGroupPairException" ->
          `InvalidTargetGroupPairException
            (Json_deserializers.invalid_target_group_pair_exception_of_yojson tree path)
      | _, "InvalidTrafficRoutingConfigurationException" ->
          `InvalidTrafficRoutingConfigurationException
            (Json_deserializers.invalid_traffic_routing_configuration_exception_of_yojson tree path)
      | _, "InvalidTriggerConfigException" ->
          `InvalidTriggerConfigException
            (Json_deserializers.invalid_trigger_config_exception_of_yojson tree path)
      | _, "LifecycleHookLimitExceededException" ->
          `LifecycleHookLimitExceededException
            (Json_deserializers.lifecycle_hook_limit_exceeded_exception_of_yojson tree path)
      | _, "TagSetListLimitExceededException" ->
          `TagSetListLimitExceededException
            (Json_deserializers.tag_set_list_limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TriggerTargetsLimitExceededException" ->
          `TriggerTargetsLimitExceededException
            (Json_deserializers.trigger_targets_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_deployment_group_input) -> [])
      ~input_serializer:(fun (request : update_deployment_group_input) ->
        Json_serializers.update_deployment_group_input_to_yojson request)
      ~shape_name:"CodeDeploy_20141006.UpdateDeploymentGroup" ~service
      ~output_deserializer:Json_deserializers.update_deployment_group_output_of_yojson
      ~error_deserializer

  let request context (request : update_deployment_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_deployment_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_deployment_output (x : get_deployment_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "deploymentInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_info v)
            x.deployment_info );
      ]

  and jmespath_of_deployment_info (x : deployment_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "overrideAlarmConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_alarm_configuration v)
            x.override_alarm_configuration );
        ( "relatedDeployments",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_related_deployments v)
            x.related_deployments );
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "computePlatform",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_compute_platform v)
            x.compute_platform );
        ( "deploymentStatusMessages",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_status_message_list v)
            x.deployment_status_messages );
        ( "fileExistsBehavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_file_exists_behavior v)
            x.file_exists_behavior );
        ( "additionalDeploymentStatusInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.additional_deployment_status_info );
        ( "loadBalancerInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_info v)
            x.load_balancer_info );
        ( "blueGreenDeploymentConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_blue_green_deployment_configuration v)
            x.blue_green_deployment_configuration );
        ( "instanceTerminationWaitTimeStarted",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.instance_termination_wait_time_started );
        ( "targetInstances",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_instances v)
            x.target_instances );
        ( "deploymentStyle",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_style v)
            x.deployment_style );
        ( "rollbackInfo",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_rollback_info v) x.rollback_info
        );
        ( "updateOutdatedInstancesOnly",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.update_outdated_instances_only );
        ( "autoRollbackConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auto_rollback_configuration v)
            x.auto_rollback_configuration );
        ( "ignoreApplicationStopFailures",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.ignore_application_stop_failures );
        ( "creator",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployment_creator v) x.creator
        );
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "deploymentOverview",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_overview v)
            x.deployment_overview );
        ( "completeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.complete_time );
        ( "startTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "createTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.create_time );
        ( "errorInformation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_error_information v)
            x.error_information );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployment_status v) x.status );
        ( "revision",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_revision_location v) x.revision
        );
        ( "previousRevision",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_revision_location v)
            x.previous_revision );
        ( "deploymentId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.deployment_id
        );
        ( "deploymentConfigName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_config_name );
        ( "deploymentGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.deployment_group_name );
        ( "applicationName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.application_name );
      ]

  and jmespath_of_alarm_configuration (x : alarm_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("alarms", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_alarm_list v) x.alarms);
        ( "ignorePollAlarmFailure",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.ignore_poll_alarm_failure );
        ( "enabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.enabled );
      ]

  and jmespath_of_alarm_list (x : alarm_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_alarm v) x)

  and jmespath_of_alarm (x : alarm) =
    Smaws_Lib.Jmespath.Object
      [ ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name) ]

  and jmespath_of_related_deployments (x : related_deployments) =
    Smaws_Lib.Jmespath.Object
      [
        ( "autoUpdateOutdatedInstancesDeploymentIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployments_list v)
            x.auto_update_outdated_instances_deployment_ids );
        ( "autoUpdateOutdatedInstancesRootDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.auto_update_outdated_instances_root_deployment_id );
      ]

  and jmespath_of_deployments_list (x : deployments_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_compute_platform (x : compute_platform) =
    Smaws_Lib.Jmespath.String
      (match x with ECS -> "ECS" | LAMBDA -> "Lambda" | SERVER -> "Server" | Unknown_value v -> v)

  and jmespath_of_deployment_status_message_list (x : deployment_status_message_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_file_exists_behavior (x : file_exists_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | RETAIN -> "RETAIN"
      | OVERWRITE -> "OVERWRITE"
      | DISALLOW -> "DISALLOW"
      | Unknown_value v -> v)

  and jmespath_of_load_balancer_info (x : load_balancer_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "targetGroupPairInfoList",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_group_pair_info_list v)
            x.target_group_pair_info_list );
        ( "targetGroupInfoList",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_group_info_list v)
            x.target_group_info_list );
        ( "elbInfoList",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_elb_info_list v) x.elb_info_list
        );
      ]

  and jmespath_of_target_group_pair_info_list (x : target_group_pair_info_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_target_group_pair_info v) x)

  and jmespath_of_target_group_pair_info (x : target_group_pair_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "testTrafficRoute",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_traffic_route v)
            x.test_traffic_route );
        ( "prodTrafficRoute",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_traffic_route v)
            x.prod_traffic_route );
        ( "targetGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_group_info_list v)
            x.target_groups );
      ]

  and jmespath_of_traffic_route (x : traffic_route) =
    Smaws_Lib.Jmespath.Object
      [
        ( "listenerArns",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_listener_arn_list v)
            x.listener_arns );
      ]

  and jmespath_of_listener_arn_list (x : listener_arn_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_target_group_info_list (x : target_group_info_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_target_group_info v) x)

  and jmespath_of_target_group_info (x : target_group_info) =
    Smaws_Lib.Jmespath.Object
      [ ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name) ]

  and jmespath_of_elb_info_list (x : elb_info_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_elb_info v) x)

  and jmespath_of_elb_info (x : elb_info) =
    Smaws_Lib.Jmespath.Object
      [ ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name) ]

  and jmespath_of_blue_green_deployment_configuration (x : blue_green_deployment_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "greenFleetProvisioningOption",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_green_fleet_provisioning_option v)
            x.green_fleet_provisioning_option );
        ( "deploymentReadyOption",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_ready_option v)
            x.deployment_ready_option );
        ( "terminateBlueInstancesOnDeploymentSuccess",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_blue_instance_termination_option v)
            x.terminate_blue_instances_on_deployment_success );
      ]

  and jmespath_of_green_fleet_provisioning_option (x : green_fleet_provisioning_option) =
    Smaws_Lib.Jmespath.Object
      [
        ( "action",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_green_fleet_provisioning_action v)
            x.action );
      ]

  and jmespath_of_green_fleet_provisioning_action (x : green_fleet_provisioning_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COPY_AUTO_SCALING_GROUP -> "COPY_AUTO_SCALING_GROUP"
      | DISCOVER_EXISTING -> "DISCOVER_EXISTING"
      | Unknown_value v -> v)

  and jmespath_of_deployment_ready_option (x : deployment_ready_option) =
    Smaws_Lib.Jmespath.Object
      [
        ( "waitTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.wait_time_in_minutes );
        ( "actionOnTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_ready_action v)
            x.action_on_timeout );
      ]

  and jmespath_of_deployment_ready_action (x : deployment_ready_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STOP_DEPLOYMENT -> "STOP_DEPLOYMENT"
      | CONTINUE_DEPLOYMENT -> "CONTINUE_DEPLOYMENT"
      | Unknown_value v -> v)

  and jmespath_of_blue_instance_termination_option (x : blue_instance_termination_option) =
    Smaws_Lib.Jmespath.Object
      [
        ( "terminationWaitTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.termination_wait_time_in_minutes );
        ( "action",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_instance_action v) x.action );
      ]

  and jmespath_of_instance_action (x : instance_action) =
    Smaws_Lib.Jmespath.String
      (match x with KEEP_ALIVE -> "KEEP_ALIVE" | TERMINATE -> "TERMINATE" | Unknown_value v -> v)

  and jmespath_of_target_instances (x : target_instances) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ec2TagSet",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ec2_tag_set v) x.ec2_tag_set );
        ( "autoScalingGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auto_scaling_group_name_list v)
            x.auto_scaling_groups );
        ( "tagFilters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ec2_tag_filter_list v)
            x.tag_filters );
      ]

  and jmespath_of_ec2_tag_set (x : ec2_tag_set) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ec2TagSetList",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ec2_tag_set_list v)
            x.ec2_tag_set_list );
      ]

  and jmespath_of_ec2_tag_set_list (x : ec2_tag_set_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ec2_tag_filter_list v) x)

  and jmespath_of_ec2_tag_filter_list (x : ec2_tag_filter_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ec2_tag_filter v) x)

  and jmespath_of_ec2_tag_filter (x : ec2_tag_filter) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Type",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ec2_tag_filter_type v) x.type_ );
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
      ]

  and jmespath_of_ec2_tag_filter_type (x : ec2_tag_filter_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | KEY_AND_VALUE -> "KEY_AND_VALUE"
      | VALUE_ONLY -> "VALUE_ONLY"
      | KEY_ONLY -> "KEY_ONLY"
      | Unknown_value v -> v)

  and jmespath_of_auto_scaling_group_name_list (x : auto_scaling_group_name_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_deployment_style (x : deployment_style) =
    Smaws_Lib.Jmespath.Object
      [
        ( "deploymentOption",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_option v)
            x.deployment_option );
        ( "deploymentType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_type v)
            x.deployment_type );
      ]

  and jmespath_of_deployment_option (x : deployment_option) =
    Smaws_Lib.Jmespath.String
      (match x with
      | WITHOUT_TRAFFIC_CONTROL -> "WITHOUT_TRAFFIC_CONTROL"
      | WITH_TRAFFIC_CONTROL -> "WITH_TRAFFIC_CONTROL"
      | Unknown_value v -> v)

  and jmespath_of_deployment_type (x : deployment_type) =
    Smaws_Lib.Jmespath.String
      (match x with BLUE_GREEN -> "BLUE_GREEN" | IN_PLACE -> "IN_PLACE" | Unknown_value v -> v)

  and jmespath_of_rollback_info (x : rollback_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "rollbackMessage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.rollback_message );
        ( "rollbackTriggeringDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.rollback_triggering_deployment_id );
        ( "rollbackDeploymentId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.rollback_deployment_id );
      ]

  and jmespath_of_auto_rollback_configuration (x : auto_rollback_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "events",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auto_rollback_events_list v)
            x.events );
        ( "enabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.enabled );
      ]

  and jmespath_of_auto_rollback_events_list (x : auto_rollback_events_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_auto_rollback_event v) x)

  and jmespath_of_auto_rollback_event (x : auto_rollback_event) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DEPLOYMENT_STOP_ON_REQUEST -> "DEPLOYMENT_STOP_ON_REQUEST"
      | DEPLOYMENT_STOP_ON_ALARM -> "DEPLOYMENT_STOP_ON_ALARM"
      | DEPLOYMENT_FAILURE -> "DEPLOYMENT_FAILURE"
      | Unknown_value v -> v)

  and jmespath_of_deployment_creator (x : deployment_creator) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AutoscalingTermination -> "autoscalingTermination"
      | CloudFormationRollback -> "CloudFormationRollback"
      | CloudFormation -> "CloudFormation"
      | CodeDeployAutoUpdate -> "CodeDeployAutoUpdate"
      | CodeDeploy -> "CodeDeploy"
      | CodeDeployRollback -> "codeDeployRollback"
      | Autoscaling -> "autoscaling"
      | User -> "user"
      | Unknown_value v -> v)

  and jmespath_of_deployment_overview (x : deployment_overview) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Ready",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v) x.ready
        );
        ( "Skipped",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.skipped );
        ( "Failed",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v) x.failed
        );
        ( "Succeeded",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.succeeded );
        ( "InProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.in_progress );
        ( "Pending",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.pending );
      ]

  and jmespath_of_error_information (x : error_information) =
    Smaws_Lib.Jmespath.Object
      [
        ( "message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ("code", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_error_code v) x.code);
      ]

  and jmespath_of_error_code (x : error_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CLOUDFORMATION_STACK_FAILURE -> "CLOUDFORMATION_STACK_FAILURE"
      | TIMEOUT -> "TIMEOUT"
      | THROTTLED -> "THROTTLED"
      | REVISION_MISSING -> "REVISION_MISSING"
      | RESOURCE_LIMIT_EXCEEDED -> "RESOURCE_LIMIT_EXCEEDED"
      | OVER_MAX_INSTANCES -> "OVER_MAX_INSTANCES"
      | NO_INSTANCES -> "NO_INSTANCES"
      | NO_EC2_SUBSCRIPTION -> "NO_EC2_SUBSCRIPTION"
      | MISSING_GITHUB_TOKEN -> "MISSING_GITHUB_TOKEN"
      | MISSING_ELB_INFORMATION -> "MISSING_ELB_INFORMATION"
      | MISSING_BLUE_GREEN_DEPLOYMENT_CONFIGURATION -> "MISSING_BLUE_GREEN_DEPLOYMENT_CONFIGURATION"
      | MANUAL_STOP -> "MANUAL_STOP"
      | INVALID_REVISION -> "INVALID_REVISION"
      | INVALID_LAMBDA_FUNCTION -> "INVALID_LAMBDA_FUNCTION"
      | INVALID_LAMBDA_CONFIGURATION -> "INVALID_LAMBDA_CONFIGURATION"
      | INVALID_ECS_SERVICE -> "INVALID_ECS_SERVICE"
      | INTERNAL_ERROR -> "INTERNAL_ERROR"
      | IAM_ROLE_PERMISSIONS -> "IAM_ROLE_PERMISSIONS"
      | IAM_ROLE_MISSING -> "IAM_ROLE_MISSING"
      | HOOK_EXECUTION_FAILURE -> "HOOK_EXECUTION_FAILURE"
      | HEALTH_CONSTRAINTS_INVALID -> "HEALTH_CONSTRAINTS_INVALID"
      | HEALTH_CONSTRAINTS -> "HEALTH_CONSTRAINTS"
      | ELB_INVALID_INSTANCE -> "ELB_INVALID_INSTANCE"
      | ELASTIC_LOAD_BALANCING_INVALID -> "ELASTIC_LOAD_BALANCING_INVALID"
      | ECS_UPDATE_ERROR -> "ECS_UPDATE_ERROR"
      | DEPLOYMENT_GROUP_MISSING -> "DEPLOYMENT_GROUP_MISSING"
      | CUSTOMER_APPLICATION_UNHEALTHY -> "CUSTOMER_APPLICATION_UNHEALTHY"
      | CODEDEPLOY_RESOURCE_CANNOT_BE_FOUND -> "CODEDEPLOY_RESOURCE_CANNOT_BE_FOUND"
      | AUTO_SCALING_IAM_ROLE_PERMISSIONS -> "AUTO_SCALING_IAM_ROLE_PERMISSIONS"
      | AUTO_SCALING_CONFIGURATION -> "AUTO_SCALING_CONFIGURATION"
      | AUTOSCALING_VALIDATION_ERROR -> "AUTOSCALING_VALIDATION_ERROR"
      | APPLICATION_MISSING -> "APPLICATION_MISSING"
      | ALARM_ACTIVE -> "ALARM_ACTIVE"
      | AGENT_ISSUE -> "AGENT_ISSUE"
      | Unknown_value v -> v)

  and jmespath_of_deployment_status (x : deployment_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | READY -> "Ready"
      | STOPPED -> "Stopped"
      | FAILED -> "Failed"
      | SUCCEEDED -> "Succeeded"
      | BAKING -> "Baking"
      | IN_PROGRESS -> "InProgress"
      | QUEUED -> "Queued"
      | CREATED -> "Created"
      | Unknown_value v -> v)

  and jmespath_of_revision_location (x : revision_location) =
    Smaws_Lib.Jmespath.Object
      [
        ( "appSpecContent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_app_spec_content v)
            x.app_spec_content );
        ("string", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_raw_string v) x.string_);
        ( "gitHubLocation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_git_hub_location v)
            x.git_hub_location );
        ( "s3Location",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_s3_location v) x.s3_location );
        ( "revisionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_revision_location_type v)
            x.revision_type );
      ]

  and jmespath_of_app_spec_content (x : app_spec_content) =
    Smaws_Lib.Jmespath.Object
      [
        ( "sha256",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.sha256 );
        ( "content",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.content );
      ]

  and jmespath_of_raw_string (x : raw_string) =
    Smaws_Lib.Jmespath.Object
      [
        ( "sha256",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.sha256 );
        ( "content",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.content );
      ]

  and jmespath_of_git_hub_location (x : git_hub_location) =
    Smaws_Lib.Jmespath.Object
      [
        ( "commitId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.commit_id );
        ( "repository",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.repository );
      ]

  and jmespath_of_s3_location (x : s3_location) =
    Smaws_Lib.Jmespath.Object
      [
        ("eTag", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.e_tag);
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ( "bundleType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_bundle_type v) x.bundle_type );
        ("key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
        ( "bucket",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket );
      ]

  and jmespath_of_bundle_type (x : bundle_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | JSON -> "JSON"
      | YAML -> "YAML"
      | Zip -> "zip"
      | TarGZip -> "tgz"
      | Tar -> "tar"
      | Unknown_value v -> v)

  and jmespath_of_revision_location_type (x : revision_location_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AppSpecContent -> "AppSpecContent"
      | String -> "String"
      | GitHub -> "GitHub"
      | S3 -> "S3"
      | Unknown_value v -> v)

  let deployment_successful =
    {
      Smaws_Lib.Waiter.name = "DeploymentSuccessful";
      operation = GetDeployment.operation;
      to_jmespath = jmespath_of_get_deployment_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "deploymentInfo.status";
                  expected = "Succeeded";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "deploymentInfo.status";
                  expected = "Failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "deploymentInfo.status";
                  expected = "Stopped";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_deployment_successful context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait deployment_successful input
end
