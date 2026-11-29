open Types
open Service_metadata

module AssociateGatewayToServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_gateway_to_server_input) -> [])
      ~input_serializer:(fun (request : associate_gateway_to_server_input) ->
        Json_serializers.associate_gateway_to_server_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.AssociateGatewayToServer" ~service
      ~output_deserializer:Json_deserializers.associate_gateway_to_server_output_of_yojson
      ~error_deserializer

  let request context (request : associate_gateway_to_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_gateway_to_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGateway = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_gateway_input) -> [])
      ~input_serializer:(fun (request : create_gateway_input) ->
        Json_serializers.create_gateway_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.CreateGateway" ~service
      ~output_deserializer:Json_deserializers.create_gateway_output_of_yojson ~error_deserializer

  let request context (request : create_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGateway = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_gateway_input) -> [])
      ~input_serializer:(fun (request : delete_gateway_input) ->
        Json_serializers.delete_gateway_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.DeleteGateway" ~service
      ~output_deserializer:Json_deserializers.delete_gateway_output_of_yojson ~error_deserializer

  let request context (request : delete_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHypervisor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hypervisor_input) -> [])
      ~input_serializer:(fun (request : delete_hypervisor_input) ->
        Json_serializers.delete_hypervisor_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.DeleteHypervisor" ~service
      ~output_deserializer:Json_deserializers.delete_hypervisor_output_of_yojson ~error_deserializer

  let request context (request : delete_hypervisor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hypervisor_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateGatewayFromServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_gateway_from_server_input) -> [])
      ~input_serializer:(fun (request : disassociate_gateway_from_server_input) ->
        Json_serializers.disassociate_gateway_from_server_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.DisassociateGatewayFromServer" ~service
      ~output_deserializer:Json_deserializers.disassociate_gateway_from_server_output_of_yojson
      ~error_deserializer

  let request context (request : disassociate_gateway_from_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_gateway_from_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_bandwidth_rate_limit_schedule_input) -> [])
      ~input_serializer:(fun (request : get_bandwidth_rate_limit_schedule_input) ->
        Json_serializers.get_bandwidth_rate_limit_schedule_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.GetBandwidthRateLimitSchedule" ~service
      ~output_deserializer:Json_deserializers.get_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : get_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetGateway = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_gateway_input) -> [])
      ~input_serializer:(fun (request : get_gateway_input) ->
        Json_serializers.get_gateway_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.GetGateway" ~service
      ~output_deserializer:Json_deserializers.get_gateway_output_of_yojson ~error_deserializer

  let request context (request : get_gateway_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_gateway_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetHypervisor = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_hypervisor_input) -> [])
      ~input_serializer:(fun (request : get_hypervisor_input) ->
        Json_serializers.get_hypervisor_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisor" ~service
      ~output_deserializer:Json_deserializers.get_hypervisor_output_of_yojson ~error_deserializer

  let request context (request : get_hypervisor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_hypervisor_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetHypervisorPropertyMappings = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_hypervisor_property_mappings_input) -> [])
      ~input_serializer:(fun (request : get_hypervisor_property_mappings_input) ->
        Json_serializers.get_hypervisor_property_mappings_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisorPropertyMappings" ~service
      ~output_deserializer:Json_deserializers.get_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer

  let request context (request : get_hypervisor_property_mappings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_hypervisor_property_mappings_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetVirtualMachine = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_virtual_machine_input) -> [])
      ~input_serializer:(fun (request : get_virtual_machine_input) ->
        Json_serializers.get_virtual_machine_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.GetVirtualMachine" ~service
      ~output_deserializer:Json_deserializers.get_virtual_machine_output_of_yojson
      ~error_deserializer

  let request context (request : get_virtual_machine_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_virtual_machine_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportHypervisorConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_hypervisor_configuration_input) -> [])
      ~input_serializer:(fun (request : import_hypervisor_configuration_input) ->
        Json_serializers.import_hypervisor_configuration_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.ImportHypervisorConfiguration" ~service
      ~output_deserializer:Json_deserializers.import_hypervisor_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : import_hypervisor_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_hypervisor_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListGateways = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_gateways_input) -> [])
      ~input_serializer:(fun (request : list_gateways_input) ->
        Json_serializers.list_gateways_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.ListGateways" ~service
      ~output_deserializer:Json_deserializers.list_gateways_output_of_yojson ~error_deserializer

  let request context (request : list_gateways_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_gateways_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_gateways_input) (output : list_gateways_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_gateways_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_gateways_output) =
    match output.gateways with Some items -> items | None -> []
end

module ListHypervisors = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hypervisors_input) -> [])
      ~input_serializer:(fun (request : list_hypervisors_input) ->
        Json_serializers.list_hypervisors_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.ListHypervisors" ~service
      ~output_deserializer:Json_deserializers.list_hypervisors_output_of_yojson ~error_deserializer

  let request context (request : list_hypervisors_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hypervisors_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_hypervisors_input) (output : list_hypervisors_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_hypervisors_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_hypervisors_output) =
    match output.hypervisors with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListVirtualMachines = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_virtual_machines_input) -> [])
      ~input_serializer:(fun (request : list_virtual_machines_input) ->
        Json_serializers.list_virtual_machines_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.ListVirtualMachines" ~service
      ~output_deserializer:Json_deserializers.list_virtual_machines_output_of_yojson
      ~error_deserializer

  let request context (request : list_virtual_machines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_virtual_machines_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_virtual_machines_input) (output : list_virtual_machines_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_virtual_machines_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_virtual_machines_output) =
    match output.virtual_machines with Some items -> items | None -> []
end

module PutBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : put_bandwidth_rate_limit_schedule_input) -> [])
      ~input_serializer:(fun (request : put_bandwidth_rate_limit_schedule_input) ->
        Json_serializers.put_bandwidth_rate_limit_schedule_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.PutBandwidthRateLimitSchedule" ~service
      ~output_deserializer:Json_deserializers.put_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request context (request : put_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_bandwidth_rate_limit_schedule_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutHypervisorPropertyMappings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_hypervisor_property_mappings_input) -> [])
      ~input_serializer:(fun (request : put_hypervisor_property_mappings_input) ->
        Json_serializers.put_hypervisor_property_mappings_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.PutHypervisorPropertyMappings" ~service
      ~output_deserializer:Json_deserializers.put_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer

  let request context (request : put_hypervisor_property_mappings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_hypervisor_property_mappings_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutMaintenanceStartTime = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_maintenance_start_time_input) -> [])
      ~input_serializer:(fun (request : put_maintenance_start_time_input) ->
        Json_serializers.put_maintenance_start_time_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.PutMaintenanceStartTime" ~service
      ~output_deserializer:Json_deserializers.put_maintenance_start_time_output_of_yojson
      ~error_deserializer

  let request context (request : put_maintenance_start_time_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_maintenance_start_time_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartVirtualMachinesMetadataSync = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_virtual_machines_metadata_sync_input) -> [])
      ~input_serializer:(fun (request : start_virtual_machines_metadata_sync_input) ->
        Json_serializers.start_virtual_machines_metadata_sync_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.StartVirtualMachinesMetadataSync" ~service
      ~output_deserializer:Json_deserializers.start_virtual_machines_metadata_sync_output_of_yojson
      ~error_deserializer

  let request context (request : start_virtual_machines_metadata_sync_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_virtual_machines_metadata_sync_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TestHypervisorConfiguration = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_hypervisor_configuration_input) -> [])
      ~input_serializer:(fun (request : test_hypervisor_configuration_input) ->
        Json_serializers.test_hypervisor_configuration_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.TestHypervisorConfiguration" ~service
      ~output_deserializer:Json_deserializers.test_hypervisor_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : test_hypervisor_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_hypervisor_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGatewayInformation = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_gateway_information_input) -> [])
      ~input_serializer:(fun (request : update_gateway_information_input) ->
        Json_serializers.update_gateway_information_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewayInformation" ~service
      ~output_deserializer:Json_deserializers.update_gateway_information_output_of_yojson
      ~error_deserializer

  let request context (request : update_gateway_information_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_gateway_information_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGatewaySoftwareNow = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : update_gateway_software_now_input) -> [])
      ~input_serializer:(fun (request : update_gateway_software_now_input) ->
        Json_serializers.update_gateway_software_now_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewaySoftwareNow" ~service
      ~output_deserializer:Json_deserializers.update_gateway_software_now_output_of_yojson
      ~error_deserializer

  let request context (request : update_gateway_software_now_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_gateway_software_now_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHypervisor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hypervisor_input) -> [])
      ~input_serializer:(fun (request : update_hypervisor_input) ->
        Json_serializers.update_hypervisor_input_to_yojson request)
      ~shape_name:"BackupOnPremises_v20210101.UpdateHypervisor" ~service
      ~output_deserializer:Json_deserializers.update_hypervisor_output_of_yojson ~error_deserializer

  let request context (request : update_hypervisor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hypervisor_input) =
    Smaws_Lib.Direct.call context operation request
end
