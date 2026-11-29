open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]

  let error_to_string = function
    | `MarketplaceCommerceAnalyticsException _ ->
        "com.amazonaws.marketplacecommerceanalytics#MarketplaceCommerceAnalyticsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "MarketplaceCommerceAnalyticsException" ->
          `MarketplaceCommerceAnalyticsException
            (Json_deserializers.marketplace_commerce_analytics_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module GenerateDataSet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_data_set_request) -> [])
      ~input_serializer:(fun (request : generate_data_set_request) ->
        Json_serializers.generate_data_set_request_to_yojson request)
      ~shape_name:"MarketplaceCommerceAnalytics20150701.GenerateDataSet" ~service
      ~output_deserializer:Json_deserializers.generate_data_set_result_of_yojson ~error_deserializer

  let request context (request : generate_data_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_data_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSupportDataExport = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_support_data_export_request) -> [])
      ~input_serializer:(fun (request : start_support_data_export_request) ->
        Json_serializers.start_support_data_export_request_to_yojson request)
      ~shape_name:"MarketplaceCommerceAnalytics20150701.StartSupportDataExport" ~service
      ~output_deserializer:Json_deserializers.start_support_data_export_result_of_yojson
      ~error_deserializer

  let request context (request : start_support_data_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_support_data_export_request) =
    Smaws_Lib.Direct.call context operation request
end
