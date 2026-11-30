open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ConflictException of conflict_exception
    | `DecoderManifestValidationException of decoder_manifest_validation_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `InvalidNodeException of invalid_node_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.iotfleetwise#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.iotfleetwise#InternalServerException"
    | `LimitExceededException _ -> "com.amazonaws.iotfleetwise#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.iotfleetwise#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.iotfleetwise#ValidationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotfleetwise#ResourceNotFoundException"
    | `ConflictException _ -> "com.amazonaws.iotfleetwise#ConflictException"
    | `DecoderManifestValidationException _ ->
        "com.amazonaws.iotfleetwise#DecoderManifestValidationException"
    | `InvalidSignalsException _ -> "com.amazonaws.iotfleetwise#InvalidSignalsException"
    | `InvalidNodeException _ -> "com.amazonaws.iotfleetwise#InvalidNodeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DecoderManifestValidationException" ->
          `DecoderManifestValidationException
            (Json_deserializers.decoder_manifest_validation_exception_of_yojson tree path)
      | _, "InvalidSignalsException" ->
          `InvalidSignalsException
            (Json_deserializers.invalid_signals_exception_of_yojson tree path)
      | _, "InvalidNodeException" ->
          `InvalidNodeException (Json_deserializers.invalid_node_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module BatchCreateVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : batch_create_vehicle_request) -> [])
      ~input_serializer:(fun (request : batch_create_vehicle_request) ->
        Json_serializers.batch_create_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.BatchCreateVehicle" ~service
      ~output_deserializer:Json_deserializers.batch_create_vehicle_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdateVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : batch_update_vehicle_request) -> [])
      ~input_serializer:(fun (request : batch_update_vehicle_request) ->
        Json_serializers.batch_update_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.BatchUpdateVehicle" ~service
      ~output_deserializer:Json_deserializers.batch_update_vehicle_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_update_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEncryptionConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_encryption_configuration_request) -> [])
      ~input_serializer:(fun (request : get_encryption_configuration_request) ->
        Json_serializers.get_encryption_configuration_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetEncryptionConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_encryption_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_encryption_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_encryption_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoggingOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ThrottlingException of throttling_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_logging_options_request) -> [])
      ~input_serializer:(fun (request : get_logging_options_request) ->
        Json_serializers.get_logging_options_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetLoggingOptions" ~service
      ~output_deserializer:Json_deserializers.get_logging_options_response_of_yojson
      ~error_deserializer

  let request context (request : get_logging_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_logging_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegisterAccountStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_register_account_status_request) -> [])
      ~input_serializer:(fun (request : get_register_account_status_request) ->
        Json_serializers.get_register_account_status_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetRegisterAccountStatus" ~service
      ~output_deserializer:Json_deserializers.get_register_account_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_register_account_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_register_account_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVehicleStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_vehicle_status_request) -> [])
      ~input_serializer:(fun (request : get_vehicle_status_request) ->
        Json_serializers.get_vehicle_status_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetVehicleStatus" ~service
      ~output_deserializer:Json_deserializers.get_vehicle_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_vehicle_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vehicle_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_vehicle_status_request) (output : get_vehicle_status_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_vehicle_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_vehicle_status_response) =
    match output.campaigns with Some items -> items | None -> []
end

module CreateCampaign = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_campaign_request) -> [])
      ~input_serializer:(fun (request : create_campaign_request) ->
        Json_serializers.create_campaign_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateCampaign" ~service
      ~output_deserializer:Json_deserializers.create_campaign_response_of_yojson ~error_deserializer

  let request context (request : create_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCampaign = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_campaign_request) -> [])
      ~input_serializer:(fun (request : get_campaign_request) ->
        Json_serializers.get_campaign_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetCampaign" ~service
      ~output_deserializer:Json_deserializers.get_campaign_response_of_yojson ~error_deserializer

  let request context (request : get_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCampaign = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_campaign_request) -> [])
      ~input_serializer:(fun (request : delete_campaign_request) ->
        Json_serializers.delete_campaign_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteCampaign" ~service
      ~output_deserializer:Json_deserializers.delete_campaign_response_of_yojson ~error_deserializer

  let request context (request : delete_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDecoderManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `DecoderManifestValidationException of decoder_manifest_validation_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_decoder_manifest_request) -> [])
      ~input_serializer:(fun (request : create_decoder_manifest_request) ->
        Json_serializers.create_decoder_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateDecoderManifest" ~service
      ~output_deserializer:Json_deserializers.create_decoder_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : create_decoder_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_decoder_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDecoderManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_decoder_manifest_request) -> [])
      ~input_serializer:(fun (request : get_decoder_manifest_request) ->
        Json_serializers.get_decoder_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetDecoderManifest" ~service
      ~output_deserializer:Json_deserializers.get_decoder_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : get_decoder_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_decoder_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDecoderManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_decoder_manifest_request) -> [])
      ~input_serializer:(fun (request : delete_decoder_manifest_request) ->
        Json_serializers.delete_decoder_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteDecoderManifest" ~service
      ~output_deserializer:Json_deserializers.delete_decoder_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : delete_decoder_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_decoder_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportDecoderManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `DecoderManifestValidationException of decoder_manifest_validation_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : import_decoder_manifest_request) -> [])
      ~input_serializer:(fun (request : import_decoder_manifest_request) ->
        Json_serializers.import_decoder_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ImportDecoderManifest" ~service
      ~output_deserializer:Json_deserializers.import_decoder_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : import_decoder_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_decoder_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_fleet_request) -> [])
      ~input_serializer:(fun (request : create_fleet_request) ->
        Json_serializers.create_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateFleet" ~service
      ~output_deserializer:Json_deserializers.create_fleet_response_of_yojson ~error_deserializer

  let request context (request : create_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_fleet_request) -> [])
      ~input_serializer:(fun (request : get_fleet_request) ->
        Json_serializers.get_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetFleet" ~service
      ~output_deserializer:Json_deserializers.get_fleet_response_of_yojson ~error_deserializer

  let request context (request : get_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_fleet_request) -> [])
      ~input_serializer:(fun (request : delete_fleet_request) ->
        Json_serializers.delete_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteFleet" ~service
      ~output_deserializer:Json_deserializers.delete_fleet_response_of_yojson ~error_deserializer

  let request context (request : delete_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCampaigns = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_campaigns_request) -> [])
      ~input_serializer:(fun (request : list_campaigns_request) ->
        Json_serializers.list_campaigns_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListCampaigns" ~service
      ~output_deserializer:Json_deserializers.list_campaigns_response_of_yojson ~error_deserializer

  let request context (request : list_campaigns_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_campaigns_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_campaigns_request) (output : list_campaigns_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_campaigns_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_campaigns_response) =
    match output.campaign_summaries with Some items -> items | None -> []
end

module ListDecoderManifestNetworkInterfaces = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_decoder_manifest_network_interfaces_request) -> [])
      ~input_serializer:(fun (request : list_decoder_manifest_network_interfaces_request) ->
        Json_serializers.list_decoder_manifest_network_interfaces_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListDecoderManifestNetworkInterfaces" ~service
      ~output_deserializer:
        Json_deserializers.list_decoder_manifest_network_interfaces_response_of_yojson
      ~error_deserializer

  let request context (request : list_decoder_manifest_network_interfaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_decoder_manifest_network_interfaces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_decoder_manifest_network_interfaces_request)
          (output : list_decoder_manifest_network_interfaces_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_decoder_manifest_network_interfaces_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_decoder_manifest_network_interfaces_response) =
    match output.network_interfaces with Some items -> items | None -> []
end

module ListDecoderManifestSignals = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_decoder_manifest_signals_request) -> [])
      ~input_serializer:(fun (request : list_decoder_manifest_signals_request) ->
        Json_serializers.list_decoder_manifest_signals_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListDecoderManifestSignals" ~service
      ~output_deserializer:Json_deserializers.list_decoder_manifest_signals_response_of_yojson
      ~error_deserializer

  let request context (request : list_decoder_manifest_signals_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_decoder_manifest_signals_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_decoder_manifest_signals_request)
          (output : list_decoder_manifest_signals_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_decoder_manifest_signals_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_decoder_manifest_signals_response) =
    match output.signal_decoders with Some items -> items | None -> []
end

module ListDecoderManifests = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_decoder_manifests_request) -> [])
      ~input_serializer:(fun (request : list_decoder_manifests_request) ->
        Json_serializers.list_decoder_manifests_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListDecoderManifests" ~service
      ~output_deserializer:Json_deserializers.list_decoder_manifests_response_of_yojson
      ~error_deserializer

  let request context (request : list_decoder_manifests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_decoder_manifests_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_decoder_manifests_request) (output : list_decoder_manifests_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_decoder_manifests_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_decoder_manifests_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListFleets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_fleets_request) -> [])
      ~input_serializer:(fun (request : list_fleets_request) ->
        Json_serializers.list_fleets_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListFleets" ~service
      ~output_deserializer:Json_deserializers.list_fleets_response_of_yojson ~error_deserializer

  let request context (request : list_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fleets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fleets_request) (output : list_fleets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fleets_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fleets_response) =
    match output.fleet_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~shape_name:"IoTAutobahnControlPlane.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_model_manifest_request) -> [])
      ~input_serializer:(fun (request : create_model_manifest_request) ->
        Json_serializers.create_model_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateModelManifest" ~service
      ~output_deserializer:Json_deserializers.create_model_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : create_model_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetModelManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_model_manifest_request) -> [])
      ~input_serializer:(fun (request : get_model_manifest_request) ->
        Json_serializers.get_model_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetModelManifest" ~service
      ~output_deserializer:Json_deserializers.get_model_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : get_model_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_model_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_model_manifest_request) -> [])
      ~input_serializer:(fun (request : delete_model_manifest_request) ->
        Json_serializers.delete_model_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteModelManifest" ~service
      ~output_deserializer:Json_deserializers.delete_model_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : delete_model_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListModelManifests = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_model_manifests_request) -> [])
      ~input_serializer:(fun (request : list_model_manifests_request) ->
        Json_serializers.list_model_manifests_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListModelManifests" ~service
      ~output_deserializer:Json_deserializers.list_model_manifests_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_manifests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_manifests_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_manifests_request) (output : list_model_manifests_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_manifests_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_manifests_response) =
    match output.summaries with Some items -> items | None -> []
end

module ListModelManifestNodes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_model_manifest_nodes_request) -> [])
      ~input_serializer:(fun (request : list_model_manifest_nodes_request) ->
        Json_serializers.list_model_manifest_nodes_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListModelManifestNodes" ~service
      ~output_deserializer:Json_deserializers.list_model_manifest_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_manifest_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_manifest_nodes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_manifest_nodes_request)
          (output : list_model_manifest_nodes_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_manifest_nodes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_model_manifest_nodes_response) =
    match output.nodes with Some items -> items | None -> []
end

module PutEncryptionConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : put_encryption_configuration_request) -> [])
      ~input_serializer:(fun (request : put_encryption_configuration_request) ->
        Json_serializers.put_encryption_configuration_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.PutEncryptionConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_encryption_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_encryption_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_encryption_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLoggingOptions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : put_logging_options_request) -> [])
      ~input_serializer:(fun (request : put_logging_options_request) ->
        Json_serializers.put_logging_options_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.PutLoggingOptions" ~service
      ~output_deserializer:Json_deserializers.put_logging_options_response_of_yojson
      ~error_deserializer

  let request context (request : put_logging_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_logging_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterAccount = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : register_account_request) -> [])
      ~input_serializer:(fun (request : register_account_request) ->
        Json_serializers.register_account_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.RegisterAccount" ~service
      ~output_deserializer:Json_deserializers.register_account_response_of_yojson
      ~error_deserializer

  let request context (request : register_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSignalCatalog = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InvalidNodeException of invalid_node_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_signal_catalog_request) -> [])
      ~input_serializer:(fun (request : create_signal_catalog_request) ->
        Json_serializers.create_signal_catalog_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateSignalCatalog" ~service
      ~output_deserializer:Json_deserializers.create_signal_catalog_response_of_yojson
      ~error_deserializer

  let request context (request : create_signal_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_signal_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSignalCatalog = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_signal_catalog_request) -> [])
      ~input_serializer:(fun (request : get_signal_catalog_request) ->
        Json_serializers.get_signal_catalog_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetSignalCatalog" ~service
      ~output_deserializer:Json_deserializers.get_signal_catalog_response_of_yojson
      ~error_deserializer

  let request context (request : get_signal_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_signal_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSignalCatalog = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_signal_catalog_request) -> [])
      ~input_serializer:(fun (request : delete_signal_catalog_request) ->
        Json_serializers.delete_signal_catalog_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteSignalCatalog" ~service
      ~output_deserializer:Json_deserializers.delete_signal_catalog_response_of_yojson
      ~error_deserializer

  let request context (request : delete_signal_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_signal_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSignalCatalogs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_signal_catalogs_request) -> [])
      ~input_serializer:(fun (request : list_signal_catalogs_request) ->
        Json_serializers.list_signal_catalogs_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListSignalCatalogs" ~service
      ~output_deserializer:Json_deserializers.list_signal_catalogs_response_of_yojson
      ~error_deserializer

  let request context (request : list_signal_catalogs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_signal_catalogs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_signal_catalogs_request) (output : list_signal_catalogs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_signal_catalogs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_signal_catalogs_response) =
    match output.summaries with Some items -> items | None -> []
end

module ImportSignalCatalog = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : import_signal_catalog_request) -> [])
      ~input_serializer:(fun (request : import_signal_catalog_request) ->
        Json_serializers.import_signal_catalog_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ImportSignalCatalog" ~service
      ~output_deserializer:Json_deserializers.import_signal_catalog_response_of_yojson
      ~error_deserializer

  let request context (request : import_signal_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_signal_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSignalCatalogNodes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_signal_catalog_nodes_request) -> [])
      ~input_serializer:(fun (request : list_signal_catalog_nodes_request) ->
        Json_serializers.list_signal_catalog_nodes_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListSignalCatalogNodes" ~service
      ~output_deserializer:Json_deserializers.list_signal_catalog_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : list_signal_catalog_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_signal_catalog_nodes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_signal_catalog_nodes_request)
          (output : list_signal_catalog_nodes_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_signal_catalog_nodes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_signal_catalog_nodes_response) =
    match output.nodes with Some items -> items | None -> []
end

module CreateStateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_state_template_request) -> [])
      ~input_serializer:(fun (request : create_state_template_request) ->
        Json_serializers.create_state_template_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateStateTemplate" ~service
      ~output_deserializer:Json_deserializers.create_state_template_response_of_yojson
      ~error_deserializer

  let request context (request : create_state_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_state_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetStateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_state_template_request) -> [])
      ~input_serializer:(fun (request : get_state_template_request) ->
        Json_serializers.get_state_template_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetStateTemplate" ~service
      ~output_deserializer:Json_deserializers.get_state_template_response_of_yojson
      ~error_deserializer

  let request context (request : get_state_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_state_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_state_template_request) -> [])
      ~input_serializer:(fun (request : delete_state_template_request) ->
        Json_serializers.delete_state_template_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteStateTemplate" ~service
      ~output_deserializer:Json_deserializers.delete_state_template_response_of_yojson
      ~error_deserializer

  let request context (request : delete_state_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_state_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListStateTemplates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_state_templates_request) -> [])
      ~input_serializer:(fun (request : list_state_templates_request) ->
        Json_serializers.list_state_templates_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListStateTemplates" ~service
      ~output_deserializer:Json_deserializers.list_state_templates_response_of_yojson
      ~error_deserializer

  let request context (request : list_state_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_state_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_state_templates_request) (output : list_state_templates_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_state_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_state_templates_response) =
    match output.summaries with Some items -> items | None -> []
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~shape_name:"IoTAutobahnControlPlane.TagResource" ~service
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
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~shape_name:"IoTAutobahnControlPlane.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCampaign = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_campaign_request) -> [])
      ~input_serializer:(fun (request : update_campaign_request) ->
        Json_serializers.update_campaign_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateCampaign" ~service
      ~output_deserializer:Json_deserializers.update_campaign_response_of_yojson ~error_deserializer

  let request context (request : update_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDecoderManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `DecoderManifestValidationException of decoder_manifest_validation_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_decoder_manifest_request) -> [])
      ~input_serializer:(fun (request : update_decoder_manifest_request) ->
        Json_serializers.update_decoder_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateDecoderManifest" ~service
      ~output_deserializer:Json_deserializers.update_decoder_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : update_decoder_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_decoder_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_fleet_request) -> [])
      ~input_serializer:(fun (request : update_fleet_request) ->
        Json_serializers.update_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateFleet" ~service
      ~output_deserializer:Json_deserializers.update_fleet_response_of_yojson ~error_deserializer

  let request context (request : update_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModelManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_model_manifest_request) -> [])
      ~input_serializer:(fun (request : update_model_manifest_request) ->
        Json_serializers.update_model_manifest_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateModelManifest" ~service
      ~output_deserializer:Json_deserializers.update_model_manifest_response_of_yojson
      ~error_deserializer

  let request context (request : update_model_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSignalCatalog = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidNodeException of invalid_node_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_signal_catalog_request) -> [])
      ~input_serializer:(fun (request : update_signal_catalog_request) ->
        Json_serializers.update_signal_catalog_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateSignalCatalog" ~service
      ~output_deserializer:Json_deserializers.update_signal_catalog_response_of_yojson
      ~error_deserializer

  let request context (request : update_signal_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_signal_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStateTemplate = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `InvalidSignalsException of invalid_signals_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_state_template_request) -> [])
      ~input_serializer:(fun (request : update_state_template_request) ->
        Json_serializers.update_state_template_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateStateTemplate" ~service
      ~output_deserializer:Json_deserializers.update_state_template_response_of_yojson
      ~error_deserializer

  let request context (request : update_state_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_state_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVehiclesInFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_vehicles_in_fleet_request) -> [])
      ~input_serializer:(fun (request : list_vehicles_in_fleet_request) ->
        Json_serializers.list_vehicles_in_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListVehiclesInFleet" ~service
      ~output_deserializer:Json_deserializers.list_vehicles_in_fleet_response_of_yojson
      ~error_deserializer

  let request context (request : list_vehicles_in_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vehicles_in_fleet_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vehicles_in_fleet_request) (output : list_vehicles_in_fleet_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vehicles_in_fleet_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_vehicles_in_fleet_response) =
    match output.vehicles with Some items -> items | None -> []
end

module CreateVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : create_vehicle_request) -> [])
      ~input_serializer:(fun (request : create_vehicle_request) ->
        Json_serializers.create_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.CreateVehicle" ~service
      ~output_deserializer:Json_deserializers.create_vehicle_response_of_yojson ~error_deserializer

  let request context (request : create_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : get_vehicle_request) -> [])
      ~input_serializer:(fun (request : get_vehicle_request) ->
        Json_serializers.get_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.GetVehicle" ~service
      ~output_deserializer:Json_deserializers.get_vehicle_response_of_yojson ~error_deserializer

  let request context (request : get_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : update_vehicle_request) -> [])
      ~input_serializer:(fun (request : update_vehicle_request) ->
        Json_serializers.update_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.UpdateVehicle" ~service
      ~output_deserializer:Json_deserializers.update_vehicle_response_of_yojson ~error_deserializer

  let request context (request : update_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : delete_vehicle_request) -> [])
      ~input_serializer:(fun (request : delete_vehicle_request) ->
        Json_serializers.delete_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DeleteVehicle" ~service
      ~output_deserializer:Json_deserializers.delete_vehicle_response_of_yojson ~error_deserializer

  let request context (request : delete_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vehicle_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVehicles = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_vehicles_request) -> [])
      ~input_serializer:(fun (request : list_vehicles_request) ->
        Json_serializers.list_vehicles_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListVehicles" ~service
      ~output_deserializer:Json_deserializers.list_vehicles_response_of_yojson ~error_deserializer

  let request context (request : list_vehicles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vehicles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vehicles_request) (output : list_vehicles_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vehicles_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_vehicles_response) =
    match output.vehicle_summaries with Some items -> items | None -> []
end

module AssociateVehicleFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : associate_vehicle_fleet_request) -> [])
      ~input_serializer:(fun (request : associate_vehicle_fleet_request) ->
        Json_serializers.associate_vehicle_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.AssociateVehicleFleet" ~service
      ~output_deserializer:Json_deserializers.associate_vehicle_fleet_response_of_yojson
      ~error_deserializer

  let request context (request : associate_vehicle_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_vehicle_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateVehicleFleet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : disassociate_vehicle_fleet_request) -> [])
      ~input_serializer:(fun (request : disassociate_vehicle_fleet_request) ->
        Json_serializers.disassociate_vehicle_fleet_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.DisassociateVehicleFleet" ~service
      ~output_deserializer:Json_deserializers.disassociate_vehicle_fleet_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_vehicle_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_vehicle_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFleetsForVehicle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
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
      ~endpoint_params:(fun (_ : list_fleets_for_vehicle_request) -> [])
      ~input_serializer:(fun (request : list_fleets_for_vehicle_request) ->
        Json_serializers.list_fleets_for_vehicle_request_to_yojson request)
      ~shape_name:"IoTAutobahnControlPlane.ListFleetsForVehicle" ~service
      ~output_deserializer:Json_deserializers.list_fleets_for_vehicle_response_of_yojson
      ~error_deserializer

  let request context (request : list_fleets_for_vehicle_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fleets_for_vehicle_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fleets_for_vehicle_request)
          (output : list_fleets_for_vehicle_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fleets_for_vehicle_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fleets_for_vehicle_response) =
    match output.fleets with Some items -> items | None -> []
end
