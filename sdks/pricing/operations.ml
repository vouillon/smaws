open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ExpiredNextTokenException of expired_next_token_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ThrottlingException of throttling_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pricing#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.pricing#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.pricing#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.pricing#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.pricing#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.pricing#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pricing#ThrottlingException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pricing#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module DescribeServices = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ExpiredNextTokenException of expired_next_token_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalErrorException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : describe_services_request) -> [])
         ~input_serializer:(fun (request : describe_services_request) ->
           Json_serializers.describe_services_request_to_yojson request)
         ~shape_name:"AWSPriceListService.DescribeServices" ~service
         ~output_deserializer:Json_deserializers.describe_services_response_of_yojson
         ~error_deserializer)

  let request context (request : describe_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_services_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_services_request) (output : describe_services_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_services_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_services_response) =
    match output.services with Some items -> items | None -> []
end

module GetAttributeValues = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ExpiredNextTokenException of expired_next_token_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalErrorException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_attribute_values_request) -> [])
         ~input_serializer:(fun (request : get_attribute_values_request) ->
           Json_serializers.get_attribute_values_request_to_yojson request)
         ~shape_name:"AWSPriceListService.GetAttributeValues" ~service
         ~output_deserializer:Json_deserializers.get_attribute_values_response_of_yojson
         ~error_deserializer)

  let request context (request : get_attribute_values_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_attribute_values_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_attribute_values_request) (output : get_attribute_values_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_attribute_values_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_attribute_values_response) =
    match output.attribute_values with Some items -> items | None -> []
end

module GetPriceListFileUrl = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalErrorException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_price_list_file_url_request) -> [])
         ~input_serializer:(fun (request : get_price_list_file_url_request) ->
           Json_serializers.get_price_list_file_url_request_to_yojson request)
         ~shape_name:"AWSPriceListService.GetPriceListFileUrl" ~service
         ~output_deserializer:Json_deserializers.get_price_list_file_url_response_of_yojson
         ~error_deserializer)

  let request context (request : get_price_list_file_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_price_list_file_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProducts = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ExpiredNextTokenException of expired_next_token_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalErrorException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_products_request) -> [])
         ~input_serializer:(fun (request : get_products_request) ->
           Json_serializers.get_products_request_to_yojson request)
         ~shape_name:"AWSPriceListService.GetProducts" ~service
         ~output_deserializer:Json_deserializers.get_products_response_of_yojson ~error_deserializer)

  let request context (request : get_products_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_products_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_products_request) (output : get_products_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_products_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_products_response) =
    match output.price_list with Some items -> items | None -> []
end

module ListPriceLists = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ExpiredNextTokenException of expired_next_token_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotFoundException of not_found_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalErrorException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_price_lists_request) -> [])
         ~input_serializer:(fun (request : list_price_lists_request) ->
           Json_serializers.list_price_lists_request_to_yojson request)
         ~shape_name:"AWSPriceListService.ListPriceLists" ~service
         ~output_deserializer:Json_deserializers.list_price_lists_response_of_yojson
         ~error_deserializer)

  let request context (request : list_price_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_price_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_price_lists_request) (output : list_price_lists_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_price_lists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_price_lists_response) =
    match output.price_lists with Some items -> items | None -> []
end
