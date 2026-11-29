open Types

module QueryCompatibleOperation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomCodeError of custom_code_error
    | `NoCustomCodeError of no_custom_code_error ] ->
    string

  val operation :
    ( Smaws_Lib.Smithy_api.Types.unit_,
      Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]
