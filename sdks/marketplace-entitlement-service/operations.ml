open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string = function
    | `InternalServiceErrorException _ ->
        "com.amazonaws.marketplaceentitlementservice#InternalServiceErrorException"
    | `InvalidParameterException _ ->
        "com.amazonaws.marketplaceentitlementservice#InvalidParameterException"
    | `ThrottlingException _ -> "com.amazonaws.marketplaceentitlementservice#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module GetEntitlements = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_entitlements_request) -> [])
      ~input_serializer:(fun (request : get_entitlements_request) ->
        Json_serializers.get_entitlements_request_to_yojson request)
      ~shape_name:"AWSMPEntitlementService.GetEntitlements" ~service
      ~output_deserializer:Json_deserializers.get_entitlements_result_of_yojson ~error_deserializer

  let request context (request : get_entitlements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_entitlements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_entitlements_request) (output : get_entitlements_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_entitlements_request) =
    Smaws_Lib.Direct.pages context paginator input
end
