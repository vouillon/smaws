open Types
open Service_metadata

module AssociateSourceViews = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.billing#BillingViewHealthStatusException"
    | `ConflictException _ -> "com.amazonaws.billing#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.billing#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : associate_source_views_request) -> [])
      ~input_serializer:(fun (request : associate_source_views_request) ->
        Json_serializers.associate_source_views_request_to_yojson request)
      ~shape_name:"AWSBilling.AssociateSourceViews" ~service
      ~output_deserializer:Json_deserializers.associate_source_views_response_of_yojson
      ~error_deserializer

  let request context (request : associate_source_views_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_source_views_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBillingView = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.billing#BillingViewHealthStatusException"
    | `ConflictException _ -> "com.amazonaws.billing#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.billing#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_billing_view_request) -> [])
      ~input_serializer:(fun (request : create_billing_view_request) ->
        Json_serializers.create_billing_view_request_to_yojson request)
      ~shape_name:"AWSBilling.CreateBillingView" ~service
      ~output_deserializer:Json_deserializers.create_billing_view_response_of_yojson
      ~error_deserializer

  let request context (request : create_billing_view_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_billing_view_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBillingView = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.billing#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_billing_view_request) -> [])
      ~input_serializer:(fun (request : delete_billing_view_request) ->
        Json_serializers.delete_billing_view_request_to_yojson request)
      ~shape_name:"AWSBilling.DeleteBillingView" ~service
      ~output_deserializer:Json_deserializers.delete_billing_view_response_of_yojson
      ~error_deserializer

  let request context (request : delete_billing_view_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_billing_view_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateSourceViews = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.billing#BillingViewHealthStatusException"
    | `ConflictException _ -> "com.amazonaws.billing#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : disassociate_source_views_request) -> [])
      ~input_serializer:(fun (request : disassociate_source_views_request) ->
        Json_serializers.disassociate_source_views_request_to_yojson request)
      ~shape_name:"AWSBilling.DisassociateSourceViews" ~service
      ~output_deserializer:Json_deserializers.disassociate_source_views_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_source_views_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_source_views_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBillingView = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : get_billing_view_request) -> [])
      ~input_serializer:(fun (request : get_billing_view_request) ->
        Json_serializers.get_billing_view_request_to_yojson request)
      ~shape_name:"AWSBilling.GetBillingView" ~service
      ~output_deserializer:Json_deserializers.get_billing_view_response_of_yojson
      ~error_deserializer

  let request context (request : get_billing_view_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_billing_view_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~shape_name:"AWSBilling.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListBillingViews = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : list_billing_views_request) -> [])
      ~input_serializer:(fun (request : list_billing_views_request) ->
        Json_serializers.list_billing_views_request_to_yojson request)
      ~shape_name:"AWSBilling.ListBillingViews" ~service
      ~output_deserializer:Json_deserializers.list_billing_views_response_of_yojson
      ~error_deserializer

  let request context (request : list_billing_views_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_billing_views_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_billing_views_request) (output : list_billing_views_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_billing_views_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_billing_views_response) =
    match Some output.billing_views with Some items -> items | None -> []
end

module ListSourceViewsForBillingView = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : list_source_views_for_billing_view_request) -> [])
      ~input_serializer:(fun (request : list_source_views_for_billing_view_request) ->
        Json_serializers.list_source_views_for_billing_view_request_to_yojson request)
      ~shape_name:"AWSBilling.ListSourceViewsForBillingView" ~service
      ~output_deserializer:Json_deserializers.list_source_views_for_billing_view_response_of_yojson
      ~error_deserializer

  let request context (request : list_source_views_for_billing_view_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_source_views_for_billing_view_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_source_views_for_billing_view_request)
          (output : list_source_views_for_billing_view_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_source_views_for_billing_view_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_source_views_for_billing_view_response) =
    match Some output.source_views with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSBilling.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSBilling.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSBilling.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBillingView = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.billing#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.billing#BillingViewHealthStatusException"
    | `ConflictException _ -> "com.amazonaws.billing#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.billing#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.billing#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.billing#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.billing#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.billing#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_billing_view_request) -> [])
      ~input_serializer:(fun (request : update_billing_view_request) ->
        Json_serializers.update_billing_view_request_to_yojson request)
      ~shape_name:"AWSBilling.UpdateBillingView" ~service
      ~output_deserializer:Json_deserializers.update_billing_view_response_of_yojson
      ~error_deserializer

  let request context (request : update_billing_view_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_billing_view_request) =
    Smaws_Lib.Direct.call context operation request
end
