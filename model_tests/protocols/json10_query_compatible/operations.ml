open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomCodeError of custom_code_error
    | `NoCustomCodeError of no_custom_code_error ]

  let error_to_string = function
    | `CustomCodeError _ -> "aws.protocoltests.json10#CustomCodeError"
    | `NoCustomCodeError _ -> "aws.protocoltests.json10#NoCustomCodeError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomCodeError" ->
          `CustomCodeError (Json_deserializers.custom_code_error_of_yojson tree path)
      | _, "NoCustomCodeError" ->
          `NoCustomCodeError (Json_deserializers.no_custom_code_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module QueryCompatibleOperation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomCodeError of custom_code_error
    | `NoCustomCodeError of no_custom_code_error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"QueryCompatibleJsonRpc10.QueryCompatibleOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end
