open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidResourceStateException of invalid_resource_state_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ServiceQuotaTemplateNotInUseException of service_quota_template_not_in_use_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `QuotaExceededException of quota_exceeded_exception
    | `TagPolicyViolationException of tag_policy_violation_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.servicequotas#AccessDeniedException"
    | `AWSServiceAccessNotEnabledException _ ->
        "com.amazonaws.servicequotas#AWSServiceAccessNotEnabledException"
    | `DependencyAccessDeniedException _ ->
        "com.amazonaws.servicequotas#DependencyAccessDeniedException"
    | `NoAvailableOrganizationException _ ->
        "com.amazonaws.servicequotas#NoAvailableOrganizationException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.servicequotas#OrganizationNotInAllFeaturesModeException"
    | `ServiceException _ -> "com.amazonaws.servicequotas#ServiceException"
    | `TemplatesNotAvailableInRegionException _ ->
        "com.amazonaws.servicequotas#TemplatesNotAvailableInRegionException"
    | `TooManyRequestsException _ -> "com.amazonaws.servicequotas#TooManyRequestsException"
    | `IllegalArgumentException _ -> "com.amazonaws.servicequotas#IllegalArgumentException"
    | `InvalidResourceStateException _ ->
        "com.amazonaws.servicequotas#InvalidResourceStateException"
    | `NoSuchResourceException _ -> "com.amazonaws.servicequotas#NoSuchResourceException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.servicequotas#ResourceAlreadyExistsException"
    | `ServiceQuotaTemplateNotInUseException _ ->
        "com.amazonaws.servicequotas#ServiceQuotaTemplateNotInUseException"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.servicequotas#InvalidPaginationTokenException"
    | `QuotaExceededException _ -> "com.amazonaws.servicequotas#QuotaExceededException"
    | `TagPolicyViolationException _ -> "com.amazonaws.servicequotas#TagPolicyViolationException"
    | `TooManyTagsException _ -> "com.amazonaws.servicequotas#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AWSServiceAccessNotEnabledException" ->
          `AWSServiceAccessNotEnabledException
            (Json_deserializers.aws_service_access_not_enabled_exception_of_yojson tree path)
      | _, "DependencyAccessDeniedException" ->
          `DependencyAccessDeniedException
            (Json_deserializers.dependency_access_denied_exception_of_yojson tree path)
      | _, "NoAvailableOrganizationException" ->
          `NoAvailableOrganizationException
            (Json_deserializers.no_available_organization_exception_of_yojson tree path)
      | _, "OrganizationNotInAllFeaturesModeException" ->
          `OrganizationNotInAllFeaturesModeException
            (Json_deserializers.organization_not_in_all_features_mode_exception_of_yojson tree path)
      | _, "ServiceException" ->
          `ServiceException (Json_deserializers.service_exception_of_yojson tree path)
      | _, "TemplatesNotAvailableInRegionException" ->
          `TemplatesNotAvailableInRegionException
            (Json_deserializers.templates_not_available_in_region_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "IllegalArgumentException" ->
          `IllegalArgumentException
            (Json_deserializers.illegal_argument_exception_of_yojson tree path)
      | _, "InvalidResourceStateException" ->
          `InvalidResourceStateException
            (Json_deserializers.invalid_resource_state_exception_of_yojson tree path)
      | _, "NoSuchResourceException" ->
          `NoSuchResourceException
            (Json_deserializers.no_such_resource_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ServiceQuotaTemplateNotInUseException" ->
          `ServiceQuotaTemplateNotInUseException
            (Json_deserializers.service_quota_template_not_in_use_exception_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "QuotaExceededException" ->
          `QuotaExceededException (Json_deserializers.quota_exceeded_exception_of_yojson tree path)
      | _, "TagPolicyViolationException" ->
          `TagPolicyViolationException
            (Json_deserializers.tag_policy_violation_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AssociateServiceQuotaTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `OrganizationNotInAllFeaturesModeException of organization_not_in_all_features_mode_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_service_quota_template_request) -> [])
      ~input_serializer:(fun (request : associate_service_quota_template_request) ->
        Json_serializers.associate_service_quota_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.AssociateServiceQuotaTemplate" ~service
      ~output_deserializer:Json_deserializers.associate_service_quota_template_response_of_yojson
      ~error_deserializer

  let request context (request : associate_service_quota_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_service_quota_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSupportCase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidResourceStateException of invalid_resource_state_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_support_case_request) -> [])
      ~input_serializer:(fun (request : create_support_case_request) ->
        Json_serializers.create_support_case_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.CreateSupportCase" ~service
      ~output_deserializer:Json_deserializers.create_support_case_response_of_yojson
      ~error_deserializer

  let request context (request : create_support_case_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_support_case_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceQuotaIncreaseRequestFromTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_quota_increase_request_from_template_request) -> [])
      ~input_serializer:(fun
          (request : delete_service_quota_increase_request_from_template_request) ->
        Json_serializers.delete_service_quota_increase_request_from_template_request_to_yojson
          request)
      ~shape_name:"ServiceQuotasV20190624.DeleteServiceQuotaIncreaseRequestFromTemplate" ~service
      ~output_deserializer:
        Json_deserializers.delete_service_quota_increase_request_from_template_response_of_yojson
      ~error_deserializer

  let request context (request : delete_service_quota_increase_request_from_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_service_quota_increase_request_from_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateServiceQuotaTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `ServiceException of service_exception
    | `ServiceQuotaTemplateNotInUseException of service_quota_template_not_in_use_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_service_quota_template_request) -> [])
      ~input_serializer:(fun (request : disassociate_service_quota_template_request) ->
        Json_serializers.disassociate_service_quota_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.DisassociateServiceQuotaTemplate" ~service
      ~output_deserializer:Json_deserializers.disassociate_service_quota_template_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_service_quota_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_service_quota_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAssociationForServiceQuotaTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `ServiceException of service_exception
    | `ServiceQuotaTemplateNotInUseException of service_quota_template_not_in_use_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_association_for_service_quota_template_request) -> [])
      ~input_serializer:(fun (request : get_association_for_service_quota_template_request) ->
        Json_serializers.get_association_for_service_quota_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetAssociationForServiceQuotaTemplate" ~service
      ~output_deserializer:
        Json_deserializers.get_association_for_service_quota_template_response_of_yojson
      ~error_deserializer

  let request context (request : get_association_for_service_quota_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_association_for_service_quota_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutoManagementConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_auto_management_configuration_request) -> [])
      ~input_serializer:(fun (request : get_auto_management_configuration_request) ->
        Json_serializers.get_auto_management_configuration_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetAutoManagementConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_auto_management_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_auto_management_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_auto_management_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAWSDefaultServiceQuota = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_aws_default_service_quota_request) -> [])
      ~input_serializer:(fun (request : get_aws_default_service_quota_request) ->
        Json_serializers.get_aws_default_service_quota_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetAWSDefaultServiceQuota" ~service
      ~output_deserializer:Json_deserializers.get_aws_default_service_quota_response_of_yojson
      ~error_deserializer

  let request context (request : get_aws_default_service_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aws_default_service_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQuotaUtilizationReport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_quota_utilization_report_request) -> [])
      ~input_serializer:(fun (request : get_quota_utilization_report_request) ->
        Json_serializers.get_quota_utilization_report_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetQuotaUtilizationReport" ~service
      ~output_deserializer:Json_deserializers.get_quota_utilization_report_response_of_yojson
      ~error_deserializer

  let request context (request : get_quota_utilization_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_quota_utilization_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRequestedServiceQuotaChange = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_requested_service_quota_change_request) -> [])
      ~input_serializer:(fun (request : get_requested_service_quota_change_request) ->
        Json_serializers.get_requested_service_quota_change_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetRequestedServiceQuotaChange" ~service
      ~output_deserializer:Json_deserializers.get_requested_service_quota_change_response_of_yojson
      ~error_deserializer

  let request context (request : get_requested_service_quota_change_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_requested_service_quota_change_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceQuota = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_quota_request) -> [])
      ~input_serializer:(fun (request : get_service_quota_request) ->
        Json_serializers.get_service_quota_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetServiceQuota" ~service
      ~output_deserializer:Json_deserializers.get_service_quota_response_of_yojson
      ~error_deserializer

  let request context (request : get_service_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_quota_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceQuotaIncreaseRequestFromTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_quota_increase_request_from_template_request) -> [])
      ~input_serializer:(fun (request : get_service_quota_increase_request_from_template_request) ->
        Json_serializers.get_service_quota_increase_request_from_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.GetServiceQuotaIncreaseRequestFromTemplate" ~service
      ~output_deserializer:
        Json_deserializers.get_service_quota_increase_request_from_template_response_of_yojson
      ~error_deserializer

  let request context (request : get_service_quota_increase_request_from_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_service_quota_increase_request_from_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAWSDefaultServiceQuotas = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aws_default_service_quotas_request) -> [])
      ~input_serializer:(fun (request : list_aws_default_service_quotas_request) ->
        Json_serializers.list_aws_default_service_quotas_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.ListAWSDefaultServiceQuotas" ~service
      ~output_deserializer:Json_deserializers.list_aws_default_service_quotas_response_of_yojson
      ~error_deserializer

  let request context (request : list_aws_default_service_quotas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aws_default_service_quotas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aws_default_service_quotas_request)
          (output : list_aws_default_service_quotas_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aws_default_service_quotas_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aws_default_service_quotas_response) =
    match output.quotas with Some items -> items | None -> []
end

module ListRequestedServiceQuotaChangeHistory = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_requested_service_quota_change_history_request) -> [])
      ~input_serializer:(fun (request : list_requested_service_quota_change_history_request) ->
        Json_serializers.list_requested_service_quota_change_history_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.ListRequestedServiceQuotaChangeHistory" ~service
      ~output_deserializer:
        Json_deserializers.list_requested_service_quota_change_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_requested_service_quota_change_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_requested_service_quota_change_history_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_requested_service_quota_change_history_request)
          (output : list_requested_service_quota_change_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_requested_service_quota_change_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_requested_service_quota_change_history_response) =
    match output.requested_quotas with Some items -> items | None -> []
end

module ListRequestedServiceQuotaChangeHistoryByQuota = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_requested_service_quota_change_history_by_quota_request) ->
        [])
      ~input_serializer:(fun
          (request : list_requested_service_quota_change_history_by_quota_request) ->
        Json_serializers.list_requested_service_quota_change_history_by_quota_request_to_yojson
          request)
      ~shape_name:"ServiceQuotasV20190624.ListRequestedServiceQuotaChangeHistoryByQuota" ~service
      ~output_deserializer:
        Json_deserializers.list_requested_service_quota_change_history_by_quota_response_of_yojson
      ~error_deserializer

  let request context (request : list_requested_service_quota_change_history_by_quota_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_requested_service_quota_change_history_by_quota_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_requested_service_quota_change_history_by_quota_request)
          (output : list_requested_service_quota_change_history_by_quota_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_requested_service_quota_change_history_by_quota_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_requested_service_quota_change_history_by_quota_response) =
    match output.requested_quotas with Some items -> items | None -> []
end

module ListServiceQuotaIncreaseRequestsInTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_service_quota_increase_requests_in_template_request) -> [])
      ~input_serializer:(fun (request : list_service_quota_increase_requests_in_template_request) ->
        Json_serializers.list_service_quota_increase_requests_in_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.ListServiceQuotaIncreaseRequestsInTemplate" ~service
      ~output_deserializer:
        Json_deserializers.list_service_quota_increase_requests_in_template_response_of_yojson
      ~error_deserializer

  let request context (request : list_service_quota_increase_requests_in_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_service_quota_increase_requests_in_template_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_quota_increase_requests_in_template_request)
          (output : list_service_quota_increase_requests_in_template_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_quota_increase_requests_in_template_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_quota_increase_requests_in_template_response) =
    match output.service_quota_increase_request_in_template_list with
    | Some items -> items
    | None -> []
end

module ListServiceQuotas = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_service_quotas_request) -> [])
      ~input_serializer:(fun (request : list_service_quotas_request) ->
        Json_serializers.list_service_quotas_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.ListServiceQuotas" ~service
      ~output_deserializer:Json_deserializers.list_service_quotas_response_of_yojson
      ~error_deserializer

  let request context (request : list_service_quotas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_quotas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_service_quotas_request) (output : list_service_quotas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_service_quotas_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_service_quotas_response) =
    match output.quotas with Some items -> items | None -> []
end

module ListServices = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_request) -> [])
      ~input_serializer:(fun (request : list_services_request) ->
        Json_serializers.list_services_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.ListServices" ~service
      ~output_deserializer:Json_deserializers.list_services_response_of_yojson ~error_deserializer

  let request context (request : list_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_request) (output : list_services_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_services_response) =
    match output.services with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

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
      ~shape_name:"ServiceQuotasV20190624.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutServiceQuotaIncreaseRequestIntoTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSServiceAccessNotEnabledException of aws_service_access_not_enabled_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `QuotaExceededException of quota_exceeded_exception
    | `ServiceException of service_exception
    | `TemplatesNotAvailableInRegionException of templates_not_available_in_region_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_service_quota_increase_request_into_template_request) -> [])
      ~input_serializer:(fun (request : put_service_quota_increase_request_into_template_request) ->
        Json_serializers.put_service_quota_increase_request_into_template_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.PutServiceQuotaIncreaseRequestIntoTemplate" ~service
      ~output_deserializer:
        Json_deserializers.put_service_quota_increase_request_into_template_response_of_yojson
      ~error_deserializer

  let request context (request : put_service_quota_increase_request_into_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : put_service_quota_increase_request_into_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestServiceQuotaIncrease = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DependencyAccessDeniedException of dependency_access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidResourceStateException of invalid_resource_state_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `QuotaExceededException of quota_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : request_service_quota_increase_request) -> [])
      ~input_serializer:(fun (request : request_service_quota_increase_request) ->
        Json_serializers.request_service_quota_increase_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.RequestServiceQuotaIncrease" ~service
      ~output_deserializer:Json_deserializers.request_service_quota_increase_response_of_yojson
      ~error_deserializer

  let request context (request : request_service_quota_increase_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_service_quota_increase_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAutoManagement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_auto_management_request) -> [])
      ~input_serializer:(fun (request : start_auto_management_request) ->
        Json_serializers.start_auto_management_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.StartAutoManagement" ~service
      ~output_deserializer:Json_deserializers.start_auto_management_response_of_yojson
      ~error_deserializer

  let request context (request : start_auto_management_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_auto_management_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartQuotaUtilizationReport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `InvalidPaginationTokenException of invalid_pagination_token_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_quota_utilization_report_request) -> [])
      ~input_serializer:(fun (request : start_quota_utilization_report_request) ->
        Json_serializers.start_quota_utilization_report_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.StartQuotaUtilizationReport" ~service
      ~output_deserializer:Json_deserializers.start_quota_utilization_report_response_of_yojson
      ~error_deserializer

  let request context (request : start_quota_utilization_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_quota_utilization_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopAutoManagement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_auto_management_request) -> [])
      ~input_serializer:(fun (request : stop_auto_management_request) ->
        Json_serializers.stop_auto_management_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.StopAutoManagement" ~service
      ~output_deserializer:Json_deserializers.stop_auto_management_response_of_yojson
      ~error_deserializer

  let request context (request : stop_auto_management_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_auto_management_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TagPolicyViolationException of tag_policy_violation_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutoManagement = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IllegalArgumentException of illegal_argument_exception
    | `NoSuchResourceException of no_such_resource_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_auto_management_request) -> [])
      ~input_serializer:(fun (request : update_auto_management_request) ->
        Json_serializers.update_auto_management_request_to_yojson request)
      ~shape_name:"ServiceQuotasV20190624.UpdateAutoManagement" ~service
      ~output_deserializer:Json_deserializers.update_auto_management_response_of_yojson
      ~error_deserializer

  let request context (request : update_auto_management_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_auto_management_request) =
    Smaws_Lib.Direct.call context operation request
end
