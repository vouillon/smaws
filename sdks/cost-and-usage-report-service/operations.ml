open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ValidationException of validation_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `DuplicateReportNameException of duplicate_report_name_exception
    | `ReportLimitReachedException of report_limit_reached_exception ]

  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.costandusagereportservice#InternalErrorException"
    | `ValidationException _ -> "com.amazonaws.costandusagereportservice#ValidationException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.costandusagereportservice#ResourceNotFoundException"
    | `DuplicateReportNameException _ ->
        "com.amazonaws.costandusagereportservice#DuplicateReportNameException"
    | `ReportLimitReachedException _ ->
        "com.amazonaws.costandusagereportservice#ReportLimitReachedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "DuplicateReportNameException" ->
          `DuplicateReportNameException
            (Json_deserializers.duplicate_report_name_exception_of_yojson tree path)
      | _, "ReportLimitReachedException" ->
          `ReportLimitReachedException
            (Json_deserializers.report_limit_reached_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module DeleteReportDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_report_definition_request) -> [])
      ~input_serializer:(fun (request : delete_report_definition_request) ->
        Json_serializers.delete_report_definition_request_to_yojson request)
      ~shape_name:"AWSOrigamiServiceGatewayService.DeleteReportDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_report_definition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_report_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_report_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReportDefinitions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalErrorException of internal_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_report_definitions_request) -> [])
      ~input_serializer:(fun (request : describe_report_definitions_request) ->
        Json_serializers.describe_report_definitions_request_to_yojson request)
      ~shape_name:"AWSOrigamiServiceGatewayService.DescribeReportDefinitions" ~service
      ~output_deserializer:Json_deserializers.describe_report_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_report_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_report_definitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_report_definitions_request)
          (output : describe_report_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_report_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"AWSOrigamiServiceGatewayService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReportDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_report_definition_request) -> [])
      ~input_serializer:(fun (request : modify_report_definition_request) ->
        Json_serializers.modify_report_definition_request_to_yojson request)
      ~shape_name:"AWSOrigamiServiceGatewayService.ModifyReportDefinition" ~service
      ~output_deserializer:Json_deserializers.modify_report_definition_response_of_yojson
      ~error_deserializer

  let request context (request : modify_report_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_report_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutReportDefinition = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DuplicateReportNameException of duplicate_report_name_exception
    | `InternalErrorException of internal_error_exception
    | `ReportLimitReachedException of report_limit_reached_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_report_definition_request) -> [])
      ~input_serializer:(fun (request : put_report_definition_request) ->
        Json_serializers.put_report_definition_request_to_yojson request)
      ~shape_name:"AWSOrigamiServiceGatewayService.PutReportDefinition" ~service
      ~output_deserializer:Json_deserializers.put_report_definition_response_of_yojson
      ~error_deserializer

  let request context (request : put_report_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_report_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"AWSOrigamiServiceGatewayService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"AWSOrigamiServiceGatewayService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
