open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception
    | `InvalidCrossAccountRoleException of invalid_cross_account_role_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PreviewGenerationInProgressException of preview_generation_in_progress_exception
    | `AssessmentRunInProgressException of assessment_run_in_progress_exception
    | `UnsupportedFeatureException of unsupported_feature_exception
    | `AgentsAlreadyRunningAssessmentException of agents_already_running_assessment_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.inspector#AccessDeniedException"
    | `InternalException _ -> "com.amazonaws.inspector#InternalException"
    | `InvalidInputException _ -> "com.amazonaws.inspector#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.inspector#NoSuchEntityException"
    | `ServiceTemporarilyUnavailableException _ ->
        "com.amazonaws.inspector#ServiceTemporarilyUnavailableException"
    | `InvalidCrossAccountRoleException _ ->
        "com.amazonaws.inspector#InvalidCrossAccountRoleException"
    | `LimitExceededException _ -> "com.amazonaws.inspector#LimitExceededException"
    | `PreviewGenerationInProgressException _ ->
        "com.amazonaws.inspector#PreviewGenerationInProgressException"
    | `AssessmentRunInProgressException _ ->
        "com.amazonaws.inspector#AssessmentRunInProgressException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.inspector#UnsupportedFeatureException"
    | `AgentsAlreadyRunningAssessmentException _ ->
        "com.amazonaws.inspector#AgentsAlreadyRunningAssessmentException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalException" ->
          `InternalException (Json_deserializers.internal_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "NoSuchEntityException" ->
          `NoSuchEntityException (Json_deserializers.no_such_entity_exception_of_yojson tree path)
      | _, "ServiceTemporarilyUnavailableException" ->
          `ServiceTemporarilyUnavailableException
            (Json_deserializers.service_temporarily_unavailable_exception_of_yojson tree path)
      | _, "InvalidCrossAccountRoleException" ->
          `InvalidCrossAccountRoleException
            (Json_deserializers.invalid_cross_account_role_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PreviewGenerationInProgressException" ->
          `PreviewGenerationInProgressException
            (Json_deserializers.preview_generation_in_progress_exception_of_yojson tree path)
      | _, "AssessmentRunInProgressException" ->
          `AssessmentRunInProgressException
            (Json_deserializers.assessment_run_in_progress_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _, "AgentsAlreadyRunningAssessmentException" ->
          `AgentsAlreadyRunningAssessmentException
            (Json_deserializers.agents_already_running_assessment_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddAttributesToFindings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_attributes_to_findings_request) -> [])
      ~input_serializer:(fun (request : add_attributes_to_findings_request) ->
        Json_serializers.add_attributes_to_findings_request_to_yojson request)
      ~shape_name:"InspectorService.AddAttributesToFindings" ~service
      ~output_deserializer:Json_deserializers.add_attributes_to_findings_response_of_yojson
      ~error_deserializer

  let request context (request : add_attributes_to_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_attributes_to_findings_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAssessmentTarget = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidCrossAccountRoleException of invalid_cross_account_role_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_assessment_target_request) -> [])
      ~input_serializer:(fun (request : create_assessment_target_request) ->
        Json_serializers.create_assessment_target_request_to_yojson request)
      ~shape_name:"InspectorService.CreateAssessmentTarget" ~service
      ~output_deserializer:Json_deserializers.create_assessment_target_response_of_yojson
      ~error_deserializer

  let request context (request : create_assessment_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_assessment_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAssessmentTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_assessment_template_request) -> [])
      ~input_serializer:(fun (request : create_assessment_template_request) ->
        Json_serializers.create_assessment_template_request_to_yojson request)
      ~shape_name:"InspectorService.CreateAssessmentTemplate" ~service
      ~output_deserializer:Json_deserializers.create_assessment_template_response_of_yojson
      ~error_deserializer

  let request context (request : create_assessment_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_assessment_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExclusionsPreview = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `PreviewGenerationInProgressException of preview_generation_in_progress_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_exclusions_preview_request) -> [])
      ~input_serializer:(fun (request : create_exclusions_preview_request) ->
        Json_serializers.create_exclusions_preview_request_to_yojson request)
      ~shape_name:"InspectorService.CreateExclusionsPreview" ~service
      ~output_deserializer:Json_deserializers.create_exclusions_preview_response_of_yojson
      ~error_deserializer

  let request context (request : create_exclusions_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_exclusions_preview_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateResourceGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_resource_group_request) -> [])
      ~input_serializer:(fun (request : create_resource_group_request) ->
        Json_serializers.create_resource_group_request_to_yojson request)
      ~shape_name:"InspectorService.CreateResourceGroup" ~service
      ~output_deserializer:Json_deserializers.create_resource_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_resource_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_resource_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssessmentRun = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AssessmentRunInProgressException of assessment_run_in_progress_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_assessment_run_request) -> [])
      ~input_serializer:(fun (request : delete_assessment_run_request) ->
        Json_serializers.delete_assessment_run_request_to_yojson request)
      ~shape_name:"InspectorService.DeleteAssessmentRun" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_assessment_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_assessment_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssessmentTarget = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AssessmentRunInProgressException of assessment_run_in_progress_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_assessment_target_request) -> [])
      ~input_serializer:(fun (request : delete_assessment_target_request) ->
        Json_serializers.delete_assessment_target_request_to_yojson request)
      ~shape_name:"InspectorService.DeleteAssessmentTarget" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_assessment_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_assessment_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssessmentTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AssessmentRunInProgressException of assessment_run_in_progress_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_assessment_template_request) -> [])
      ~input_serializer:(fun (request : delete_assessment_template_request) ->
        Json_serializers.delete_assessment_template_request_to_yojson request)
      ~shape_name:"InspectorService.DeleteAssessmentTemplate" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_assessment_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_assessment_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAssessmentRuns = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_assessment_runs_request) -> [])
      ~input_serializer:(fun (request : describe_assessment_runs_request) ->
        Json_serializers.describe_assessment_runs_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeAssessmentRuns" ~service
      ~output_deserializer:Json_deserializers.describe_assessment_runs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_assessment_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_assessment_runs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAssessmentTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_assessment_targets_request) -> [])
      ~input_serializer:(fun (request : describe_assessment_targets_request) ->
        Json_serializers.describe_assessment_targets_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeAssessmentTargets" ~service
      ~output_deserializer:Json_deserializers.describe_assessment_targets_response_of_yojson
      ~error_deserializer

  let request context (request : describe_assessment_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_assessment_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAssessmentTemplates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_assessment_templates_request) -> [])
      ~input_serializer:(fun (request : describe_assessment_templates_request) ->
        Json_serializers.describe_assessment_templates_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeAssessmentTemplates" ~service
      ~output_deserializer:Json_deserializers.describe_assessment_templates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_assessment_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_assessment_templates_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCrossAccountAccessRole = struct
  type errors = [ Smaws_Lib.Protocols.AwsJson.error | `InternalException of internal_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"InspectorService.DescribeCrossAccountAccessRole" ~service
      ~output_deserializer:Json_deserializers.describe_cross_account_access_role_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExclusions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_exclusions_request) -> [])
      ~input_serializer:(fun (request : describe_exclusions_request) ->
        Json_serializers.describe_exclusions_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeExclusions" ~service
      ~output_deserializer:Json_deserializers.describe_exclusions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_exclusions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_exclusions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFindings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_findings_request) -> [])
      ~input_serializer:(fun (request : describe_findings_request) ->
        Json_serializers.describe_findings_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeFindings" ~service
      ~output_deserializer:Json_deserializers.describe_findings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_findings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourceGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_groups_request) -> [])
      ~input_serializer:(fun (request : describe_resource_groups_request) ->
        Json_serializers.describe_resource_groups_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeResourceGroups" ~service
      ~output_deserializer:Json_deserializers.describe_resource_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRulesPackages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_rules_packages_request) -> [])
      ~input_serializer:(fun (request : describe_rules_packages_request) ->
        Json_serializers.describe_rules_packages_request_to_yojson request)
      ~shape_name:"InspectorService.DescribeRulesPackages" ~service
      ~output_deserializer:Json_deserializers.describe_rules_packages_response_of_yojson
      ~error_deserializer

  let request context (request : describe_rules_packages_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rules_packages_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAssessmentReport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AssessmentRunInProgressException of assessment_run_in_progress_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception
    | `UnsupportedFeatureException of unsupported_feature_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_assessment_report_request) -> [])
      ~input_serializer:(fun (request : get_assessment_report_request) ->
        Json_serializers.get_assessment_report_request_to_yojson request)
      ~shape_name:"InspectorService.GetAssessmentReport" ~service
      ~output_deserializer:Json_deserializers.get_assessment_report_response_of_yojson
      ~error_deserializer

  let request context (request : get_assessment_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_assessment_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetExclusionsPreview = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_exclusions_preview_request) -> [])
      ~input_serializer:(fun (request : get_exclusions_preview_request) ->
        Json_serializers.get_exclusions_preview_request_to_yojson request)
      ~shape_name:"InspectorService.GetExclusionsPreview" ~service
      ~output_deserializer:Json_deserializers.get_exclusions_preview_response_of_yojson
      ~error_deserializer

  let request context (request : get_exclusions_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_exclusions_preview_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_exclusions_preview_request) (output : get_exclusions_preview_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_exclusions_preview_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetTelemetryMetadata = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_telemetry_metadata_request) -> [])
      ~input_serializer:(fun (request : get_telemetry_metadata_request) ->
        Json_serializers.get_telemetry_metadata_request_to_yojson request)
      ~shape_name:"InspectorService.GetTelemetryMetadata" ~service
      ~output_deserializer:Json_deserializers.get_telemetry_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_telemetry_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_telemetry_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssessmentRunAgents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assessment_run_agents_request) -> [])
      ~input_serializer:(fun (request : list_assessment_run_agents_request) ->
        Json_serializers.list_assessment_run_agents_request_to_yojson request)
      ~shape_name:"InspectorService.ListAssessmentRunAgents" ~service
      ~output_deserializer:Json_deserializers.list_assessment_run_agents_response_of_yojson
      ~error_deserializer

  let request context (request : list_assessment_run_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assessment_run_agents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_assessment_run_agents_request)
          (output : list_assessment_run_agents_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_assessment_run_agents_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAssessmentRuns = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assessment_runs_request) -> [])
      ~input_serializer:(fun (request : list_assessment_runs_request) ->
        Json_serializers.list_assessment_runs_request_to_yojson request)
      ~shape_name:"InspectorService.ListAssessmentRuns" ~service
      ~output_deserializer:Json_deserializers.list_assessment_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_assessment_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assessment_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_assessment_runs_request) (output : list_assessment_runs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_assessment_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAssessmentTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assessment_targets_request) -> [])
      ~input_serializer:(fun (request : list_assessment_targets_request) ->
        Json_serializers.list_assessment_targets_request_to_yojson request)
      ~shape_name:"InspectorService.ListAssessmentTargets" ~service
      ~output_deserializer:Json_deserializers.list_assessment_targets_response_of_yojson
      ~error_deserializer

  let request context (request : list_assessment_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assessment_targets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_assessment_targets_request)
          (output : list_assessment_targets_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_assessment_targets_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAssessmentTemplates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assessment_templates_request) -> [])
      ~input_serializer:(fun (request : list_assessment_templates_request) ->
        Json_serializers.list_assessment_templates_request_to_yojson request)
      ~shape_name:"InspectorService.ListAssessmentTemplates" ~service
      ~output_deserializer:Json_deserializers.list_assessment_templates_response_of_yojson
      ~error_deserializer

  let request context (request : list_assessment_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assessment_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_assessment_templates_request)
          (output : list_assessment_templates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_assessment_templates_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEventSubscriptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_event_subscriptions_request) -> [])
      ~input_serializer:(fun (request : list_event_subscriptions_request) ->
        Json_serializers.list_event_subscriptions_request_to_yojson request)
      ~shape_name:"InspectorService.ListEventSubscriptions" ~service
      ~output_deserializer:Json_deserializers.list_event_subscriptions_response_of_yojson
      ~error_deserializer

  let request context (request : list_event_subscriptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_subscriptions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_event_subscriptions_request)
          (output : list_event_subscriptions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_event_subscriptions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListExclusions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_exclusions_request) -> [])
      ~input_serializer:(fun (request : list_exclusions_request) ->
        Json_serializers.list_exclusions_request_to_yojson request)
      ~shape_name:"InspectorService.ListExclusions" ~service
      ~output_deserializer:Json_deserializers.list_exclusions_response_of_yojson ~error_deserializer

  let request context (request : list_exclusions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_exclusions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_exclusions_request) (output : list_exclusions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_exclusions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListFindings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_findings_request) -> [])
      ~input_serializer:(fun (request : list_findings_request) ->
        Json_serializers.list_findings_request_to_yojson request)
      ~shape_name:"InspectorService.ListFindings" ~service
      ~output_deserializer:Json_deserializers.list_findings_response_of_yojson ~error_deserializer

  let request context (request : list_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_findings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_findings_request) (output : list_findings_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_findings_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListRulesPackages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rules_packages_request) -> [])
      ~input_serializer:(fun (request : list_rules_packages_request) ->
        Json_serializers.list_rules_packages_request_to_yojson request)
      ~shape_name:"InspectorService.ListRulesPackages" ~service
      ~output_deserializer:Json_deserializers.list_rules_packages_response_of_yojson
      ~error_deserializer

  let request context (request : list_rules_packages_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rules_packages_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rules_packages_request) (output : list_rules_packages_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rules_packages_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"InspectorService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PreviewAgents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidCrossAccountRoleException of invalid_cross_account_role_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : preview_agents_request) -> [])
      ~input_serializer:(fun (request : preview_agents_request) ->
        Json_serializers.preview_agents_request_to_yojson request)
      ~shape_name:"InspectorService.PreviewAgents" ~service
      ~output_deserializer:Json_deserializers.preview_agents_response_of_yojson ~error_deserializer

  let request context (request : preview_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : preview_agents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : preview_agents_request) (output : preview_agents_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : preview_agents_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module RegisterCrossAccountAccessRole = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidCrossAccountRoleException of invalid_cross_account_role_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_cross_account_access_role_request) -> [])
      ~input_serializer:(fun (request : register_cross_account_access_role_request) ->
        Json_serializers.register_cross_account_access_role_request_to_yojson request)
      ~shape_name:"InspectorService.RegisterCrossAccountAccessRole" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : register_cross_account_access_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_cross_account_access_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveAttributesFromFindings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_attributes_from_findings_request) -> [])
      ~input_serializer:(fun (request : remove_attributes_from_findings_request) ->
        Json_serializers.remove_attributes_from_findings_request_to_yojson request)
      ~shape_name:"InspectorService.RemoveAttributesFromFindings" ~service
      ~output_deserializer:Json_deserializers.remove_attributes_from_findings_response_of_yojson
      ~error_deserializer

  let request context (request : remove_attributes_from_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_attributes_from_findings_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : set_tags_for_resource_request) ->
        Json_serializers.set_tags_for_resource_request_to_yojson request)
      ~shape_name:"InspectorService.SetTagsForResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAssessmentRun = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AgentsAlreadyRunningAssessmentException of agents_already_running_assessment_exception
    | `InternalException of internal_exception
    | `InvalidCrossAccountRoleException of invalid_cross_account_role_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_assessment_run_request) -> [])
      ~input_serializer:(fun (request : start_assessment_run_request) ->
        Json_serializers.start_assessment_run_request_to_yojson request)
      ~shape_name:"InspectorService.StartAssessmentRun" ~service
      ~output_deserializer:Json_deserializers.start_assessment_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_assessment_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_assessment_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAssessmentRun = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_assessment_run_request) -> [])
      ~input_serializer:(fun (request : stop_assessment_run_request) ->
        Json_serializers.stop_assessment_run_request_to_yojson request)
      ~shape_name:"InspectorService.StopAssessmentRun" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_assessment_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_assessment_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubscribeToEvent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : subscribe_to_event_request) -> [])
      ~input_serializer:(fun (request : subscribe_to_event_request) ->
        Json_serializers.subscribe_to_event_request_to_yojson request)
      ~shape_name:"InspectorService.SubscribeToEvent" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : subscribe_to_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : subscribe_to_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnsubscribeFromEvent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unsubscribe_from_event_request) -> [])
      ~input_serializer:(fun (request : unsubscribe_from_event_request) ->
        Json_serializers.unsubscribe_from_event_request_to_yojson request)
      ~shape_name:"InspectorService.UnsubscribeFromEvent" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : unsubscribe_from_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unsubscribe_from_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAssessmentTarget = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalException of internal_exception
    | `InvalidInputException of invalid_input_exception
    | `NoSuchEntityException of no_such_entity_exception
    | `ServiceTemporarilyUnavailableException of service_temporarily_unavailable_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_assessment_target_request) -> [])
      ~input_serializer:(fun (request : update_assessment_target_request) ->
        Json_serializers.update_assessment_target_request_to_yojson request)
      ~shape_name:"InspectorService.UpdateAssessmentTarget" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_assessment_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_assessment_target_request) =
    Smaws_Lib.Direct.call context operation request
end
