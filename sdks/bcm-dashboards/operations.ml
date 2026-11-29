open Types
open Service_metadata

module CreateDashboard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmdashboards#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : create_dashboard_request) -> [])
      ~input_serializer:(fun (request : create_dashboard_request) ->
        Json_serializers.create_dashboard_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.CreateDashboard" ~service
      ~output_deserializer:Json_deserializers.create_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : create_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScheduledReport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.bcmdashboards#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmdashboards#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_scheduled_report_request) -> [])
      ~input_serializer:(fun (request : create_scheduled_report_request) ->
        Json_serializers.create_scheduled_report_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.CreateScheduledReport" ~service
      ~output_deserializer:Json_deserializers.create_scheduled_report_response_of_yojson
      ~error_deserializer

  let request context (request : create_scheduled_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_scheduled_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDashboard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_dashboard_request) -> [])
      ~input_serializer:(fun (request : delete_dashboard_request) ->
        Json_serializers.delete_dashboard_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.DeleteDashboard" ~service
      ~output_deserializer:Json_deserializers.delete_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : delete_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledReport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_scheduled_report_request) -> [])
      ~input_serializer:(fun (request : delete_scheduled_report_request) ->
        Json_serializers.delete_scheduled_report_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.DeleteScheduledReport" ~service
      ~output_deserializer:Json_deserializers.delete_scheduled_report_response_of_yojson
      ~error_deserializer

  let request context (request : delete_scheduled_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteScheduledReport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.bcmdashboards#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : execute_scheduled_report_request) -> [])
      ~input_serializer:(fun (request : execute_scheduled_report_request) ->
        Json_serializers.execute_scheduled_report_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.ExecuteScheduledReport" ~service
      ~output_deserializer:Json_deserializers.execute_scheduled_report_response_of_yojson
      ~error_deserializer

  let request context (request : execute_scheduled_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_scheduled_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDashboard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : get_dashboard_request) -> [])
      ~input_serializer:(fun (request : get_dashboard_request) ->
        Json_serializers.get_dashboard_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.GetDashboard" ~service
      ~output_deserializer:Json_deserializers.get_dashboard_response_of_yojson ~error_deserializer

  let request context (request : get_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
      ~input_serializer:(fun (request : get_resource_policy_request) ->
        Json_serializers.get_resource_policy_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetScheduledReport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : get_scheduled_report_request) -> [])
      ~input_serializer:(fun (request : get_scheduled_report_request) ->
        Json_serializers.get_scheduled_report_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.GetScheduledReport" ~service
      ~output_deserializer:Json_deserializers.get_scheduled_report_response_of_yojson
      ~error_deserializer

  let request context (request : get_scheduled_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scheduled_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDashboards = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_dashboards_request) -> [])
      ~input_serializer:(fun (request : list_dashboards_request) ->
        Json_serializers.list_dashboards_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.ListDashboards" ~service
      ~output_deserializer:Json_deserializers.list_dashboards_response_of_yojson ~error_deserializer

  let request context (request : list_dashboards_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dashboards_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dashboards_request) (output : list_dashboards_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dashboards_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dashboards_response) =
    match Some output.dashboards with Some items -> items | None -> []
end

module ListScheduledReports = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_scheduled_reports_request) -> [])
      ~input_serializer:(fun (request : list_scheduled_reports_request) ->
        Json_serializers.list_scheduled_reports_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.ListScheduledReports" ~service
      ~output_deserializer:Json_deserializers.list_scheduled_reports_response_of_yojson
      ~error_deserializer

  let request context (request : list_scheduled_reports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_scheduled_reports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_scheduled_reports_request) (output : list_scheduled_reports_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_scheduled_reports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_scheduled_reports_response) =
    match Some output.scheduled_reports with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDashboard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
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
      ~endpoint_params:(fun (_ : update_dashboard_request) -> [])
      ~input_serializer:(fun (request : update_dashboard_request) ->
        Json_serializers.update_dashboard_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.UpdateDashboard" ~service
      ~output_deserializer:Json_deserializers.update_dashboard_response_of_yojson
      ~error_deserializer

  let request context (request : update_dashboard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dashboard_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScheduledReport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmdashboards#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.bcmdashboards#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.bcmdashboards#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmdashboards#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.bcmdashboards#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmdashboards#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_scheduled_report_request) -> [])
      ~input_serializer:(fun (request : update_scheduled_report_request) ->
        Json_serializers.update_scheduled_report_request_to_yojson request)
      ~shape_name:"AWSBCMDashboardsService.UpdateScheduledReport" ~service
      ~output_deserializer:Json_deserializers.update_scheduled_report_response_of_yojson
      ~error_deserializer

  let request context (request : update_scheduled_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_scheduled_report_request) =
    Smaws_Lib.Direct.call context operation request
end
