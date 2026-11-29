open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.bcmrecommendedactions#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.bcmrecommendedactions#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.bcmrecommendedactions#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.bcmrecommendedactions#ValidationException"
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
end

module ListRecommendedActions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_recommended_actions_request) -> [])
      ~input_serializer:(fun (request : list_recommended_actions_request) ->
        Json_serializers.list_recommended_actions_request_to_yojson request)
      ~shape_name:"AWSBillingAndCostManagementRecommendedActions.ListRecommendedActions" ~service
      ~output_deserializer:Json_deserializers.list_recommended_actions_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommended_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommended_actions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommended_actions_request)
          (output : list_recommended_actions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommended_actions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommended_actions_response) =
    match Some output.recommended_actions with Some items -> items | None -> []
end
