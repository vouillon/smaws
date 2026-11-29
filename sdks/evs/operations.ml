open Types
open Service_metadata

module AssociateEipToVlan = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : associate_eip_to_vlan_request) -> [])
         ~input_serializer:(fun (request : associate_eip_to_vlan_request) ->
           Json_serializers.associate_eip_to_vlan_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.AssociateEipToVlan" ~service
         ~output_deserializer:Json_deserializers.associate_eip_to_vlan_response_of_yojson
         ~error_deserializer)

  let request context (request : associate_eip_to_vlan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_eip_to_vlan_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEntitlement = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_entitlement_request) -> [])
         ~input_serializer:(fun (request : create_entitlement_request) ->
           Json_serializers.create_entitlement_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.CreateEntitlement" ~service
         ~output_deserializer:Json_deserializers.create_entitlement_response_of_yojson
         ~error_deserializer)

  let request context (request : create_entitlement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_entitlement_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironment = struct
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_environment_request) -> [])
      ~input_serializer:(fun (request : create_environment_request) ->
        Json_serializers.create_environment_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.CreateEnvironment" ~service
      ~output_deserializer:Json_deserializers.create_environment_response_of_yojson
      ~error_deserializer

  let request context (request : create_environment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironmentConnector = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_connector_request) -> [])
         ~input_serializer:(fun (request : create_environment_connector_request) ->
           Json_serializers.create_environment_connector_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.CreateEnvironmentConnector" ~service
         ~output_deserializer:Json_deserializers.create_environment_connector_response_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironmentHost = struct
  let error_to_string = function
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_environment_host_request) -> [])
         ~input_serializer:(fun (request : create_environment_host_request) ->
           Json_serializers.create_environment_host_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.CreateEnvironmentHost" ~service
         ~output_deserializer:Json_deserializers.create_environment_host_response_of_yojson
         ~error_deserializer)

  let request context (request : create_environment_host_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_host_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEntitlement = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_entitlement_request) -> [])
         ~input_serializer:(fun (request : delete_entitlement_request) ->
           Json_serializers.delete_entitlement_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.DeleteEntitlement" ~service
         ~output_deserializer:Json_deserializers.delete_entitlement_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_entitlement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_entitlement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironment = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_environment_request) -> [])
      ~input_serializer:(fun (request : delete_environment_request) ->
        Json_serializers.delete_environment_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.DeleteEnvironment" ~service
      ~output_deserializer:Json_deserializers.delete_environment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_environment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentConnector = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_environment_connector_request) -> [])
         ~input_serializer:(fun (request : delete_environment_connector_request) ->
           Json_serializers.delete_environment_connector_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.DeleteEnvironmentConnector" ~service
         ~output_deserializer:Json_deserializers.delete_environment_connector_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_environment_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentHost = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_environment_host_request) -> [])
      ~input_serializer:(fun (request : delete_environment_host_request) ->
        Json_serializers.delete_environment_host_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.DeleteEnvironmentHost" ~service
      ~output_deserializer:Json_deserializers.delete_environment_host_response_of_yojson
      ~error_deserializer

  let request context (request : delete_environment_host_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_host_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateEipFromVlan = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : disassociate_eip_from_vlan_request) -> [])
         ~input_serializer:(fun (request : disassociate_eip_from_vlan_request) ->
           Json_serializers.disassociate_eip_from_vlan_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.DisassociateEipFromVlan" ~service
         ~output_deserializer:Json_deserializers.disassociate_eip_from_vlan_response_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_eip_from_vlan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_eip_from_vlan_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDepotUrl = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_depot_url_request) -> [])
         ~input_serializer:(fun (request : get_depot_url_request) ->
           Json_serializers.get_depot_url_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.GetDepotUrl" ~service
         ~output_deserializer:Json_deserializers.get_depot_url_response_of_yojson
         ~error_deserializer)

  let request context (request : get_depot_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_depot_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironment = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_environment_request) -> [])
      ~input_serializer:(fun (request : get_environment_request) ->
        Json_serializers.get_environment_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.GetEnvironment" ~service
      ~output_deserializer:Json_deserializers.get_environment_response_of_yojson ~error_deserializer

  let request context (request : get_environment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVersions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.evs#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_versions_request) -> [])
         ~input_serializer:(fun (request : get_versions_request) ->
           Json_serializers.get_versions_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.GetVersions" ~service
         ~output_deserializer:Json_deserializers.get_versions_response_of_yojson ~error_deserializer)

  let request context (request : get_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEnvironmentConnectors = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_environment_connectors_request) -> [])
      ~input_serializer:(fun (request : list_environment_connectors_request) ->
        Json_serializers.list_environment_connectors_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListEnvironmentConnectors" ~service
      ~output_deserializer:Json_deserializers.list_environment_connectors_response_of_yojson
      ~error_deserializer

  let request context (request : list_environment_connectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_connectors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_connectors_request)
          (output : list_environment_connectors_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_connectors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_connectors_response) =
    match output.connectors with Some items -> items | None -> []
end

module ListEnvironmentHosts = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_environment_hosts_request) -> [])
      ~input_serializer:(fun (request : list_environment_hosts_request) ->
        Json_serializers.list_environment_hosts_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListEnvironmentHosts" ~service
      ~output_deserializer:Json_deserializers.list_environment_hosts_response_of_yojson
      ~error_deserializer

  let request context (request : list_environment_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_hosts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_hosts_request) (output : list_environment_hosts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_hosts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_hosts_response) =
    match output.environment_hosts with Some items -> items | None -> []
end

module ListEnvironmentVlans = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_environment_vlans_request) -> [])
      ~input_serializer:(fun (request : list_environment_vlans_request) ->
        Json_serializers.list_environment_vlans_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListEnvironmentVlans" ~service
      ~output_deserializer:Json_deserializers.list_environment_vlans_response_of_yojson
      ~error_deserializer

  let request context (request : list_environment_vlans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environment_vlans_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environment_vlans_request) (output : list_environment_vlans_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environment_vlans_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environment_vlans_response) =
    match output.environment_vlans with Some items -> items | None -> []
end

module ListEnvironments = struct
  let error_to_string = function
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_environments_request) -> [])
      ~input_serializer:(fun (request : list_environments_request) ->
        Json_serializers.list_environments_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListEnvironments" ~service
      ~output_deserializer:Json_deserializers.list_environments_response_of_yojson
      ~error_deserializer

  let request context (request : list_environments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environments_request) (output : list_environments_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environments_response) =
    match output.environment_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVmEntitlements = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vm_entitlements_request) -> [])
      ~input_serializer:(fun (request : list_vm_entitlements_request) ->
        Json_serializers.list_vm_entitlements_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.ListVmEntitlements" ~service
      ~output_deserializer:Json_deserializers.list_vm_entitlements_response_of_yojson
      ~error_deserializer

  let request context (request : list_vm_entitlements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vm_entitlements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vm_entitlements_request) (output : list_vm_entitlements_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vm_entitlements_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_vm_entitlements_response) =
    match output.entitlements with Some items -> items | None -> []
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.evs#ServiceQuotaExceededException"
    | `TagPolicyException _ -> "com.amazonaws.evs#TagPolicyException"
    | `TooManyTagsException _ -> "com.amazonaws.evs#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `TagPolicyException _ -> "com.amazonaws.evs#TagPolicyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TagPolicyException" ->
          `TagPolicyException (Json_deserializers.tag_policy_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonElasticVMwareService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironmentConnector = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.evs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.evs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.evs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_environment_connector_request) -> [])
         ~input_serializer:(fun (request : update_environment_connector_request) ->
           Json_serializers.update_environment_connector_request_to_yojson request)
         ~shape_name:"AmazonElasticVMwareService.UpdateEnvironmentConnector" ~service
         ~output_deserializer:Json_deserializers.update_environment_connector_response_of_yojson
         ~error_deserializer)

  let request context (request : update_environment_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_connector_request) =
    Smaws_Lib.Direct.call context operation request
end
