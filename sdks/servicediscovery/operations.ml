open Types
open Service_metadata

module CreateHttpNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceAlreadyExists _ -> "com.amazonaws.servicediscovery#NamespaceAlreadyExists"
    | `ResourceLimitExceeded _ -> "com.amazonaws.servicediscovery#ResourceLimitExceeded"
    | `TooManyTagsException _ -> "com.amazonaws.servicediscovery#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceAlreadyExists" ->
          `NamespaceAlreadyExists (Json_deserializers.namespace_already_exists_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_http_namespace_request) -> [])
      ~input_serializer:(fun (request : create_http_namespace_request) ->
        Json_serializers.create_http_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.CreateHttpNamespace" ~service
      ~output_deserializer:Json_deserializers.create_http_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : create_http_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_http_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePrivateDnsNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceAlreadyExists _ -> "com.amazonaws.servicediscovery#NamespaceAlreadyExists"
    | `ResourceLimitExceeded _ -> "com.amazonaws.servicediscovery#ResourceLimitExceeded"
    | `TooManyTagsException _ -> "com.amazonaws.servicediscovery#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceAlreadyExists" ->
          `NamespaceAlreadyExists (Json_deserializers.namespace_already_exists_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_private_dns_namespace_request) -> [])
      ~input_serializer:(fun (request : create_private_dns_namespace_request) ->
        Json_serializers.create_private_dns_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.CreatePrivateDnsNamespace" ~service
      ~output_deserializer:Json_deserializers.create_private_dns_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : create_private_dns_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_private_dns_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePublicDnsNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceAlreadyExists _ -> "com.amazonaws.servicediscovery#NamespaceAlreadyExists"
    | `ResourceLimitExceeded _ -> "com.amazonaws.servicediscovery#ResourceLimitExceeded"
    | `TooManyTagsException _ -> "com.amazonaws.servicediscovery#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceAlreadyExists" ->
          `NamespaceAlreadyExists (Json_deserializers.namespace_already_exists_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_public_dns_namespace_request) -> [])
      ~input_serializer:(fun (request : create_public_dns_namespace_request) ->
        Json_serializers.create_public_dns_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.CreatePublicDnsNamespace" ~service
      ~output_deserializer:Json_deserializers.create_public_dns_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : create_public_dns_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_public_dns_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateService = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `ResourceLimitExceeded _ -> "com.amazonaws.servicediscovery#ResourceLimitExceeded"
    | `ServiceAlreadyExists _ -> "com.amazonaws.servicediscovery#ServiceAlreadyExists"
    | `TooManyTagsException _ -> "com.amazonaws.servicediscovery#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ServiceAlreadyExists" ->
          `ServiceAlreadyExists (Json_deserializers.service_already_exists_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_service_request) -> [])
      ~input_serializer:(fun (request : create_service_request) ->
        Json_serializers.create_service_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.CreateService" ~service
      ~output_deserializer:Json_deserializers.create_service_response_of_yojson ~error_deserializer

  let request context (request : create_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_namespace_request) -> [])
      ~input_serializer:(fun (request : delete_namespace_request) ->
        Json_serializers.delete_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DeleteNamespace" ~service
      ~output_deserializer:Json_deserializers.delete_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : delete_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteService = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_request) -> [])
      ~input_serializer:(fun (request : delete_service_request) ->
        Json_serializers.delete_service_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DeleteService" ~service
      ~output_deserializer:Json_deserializers.delete_service_response_of_yojson ~error_deserializer

  let request context (request : delete_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceAttributes = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_attributes_request) -> [])
      ~input_serializer:(fun (request : delete_service_attributes_request) ->
        Json_serializers.delete_service_attributes_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DeleteServiceAttributes" ~service
      ~output_deserializer:Json_deserializers.delete_service_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : delete_service_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterInstance = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InstanceNotFound _ -> "com.amazonaws.servicediscovery#InstanceNotFound"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InstanceNotFound" ->
          `InstanceNotFound (Json_deserializers.instance_not_found_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_instance_request) -> [])
      ~input_serializer:(fun (request : deregister_instance_request) ->
        Json_serializers.deregister_instance_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DeregisterInstance" ~service
      ~output_deserializer:Json_deserializers.deregister_instance_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DiscoverInstances = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `RequestLimitExceeded _ -> "com.amazonaws.servicediscovery#RequestLimitExceeded"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : discover_instances_request) -> [])
      ~input_serializer:(fun (request : discover_instances_request) ->
        Json_serializers.discover_instances_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DiscoverInstances" ~service
      ~output_deserializer:Json_deserializers.discover_instances_response_of_yojson
      ~error_deserializer

  let request context (request : discover_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : discover_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DiscoverInstancesRevision = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `RequestLimitExceeded _ -> "com.amazonaws.servicediscovery#RequestLimitExceeded"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "RequestLimitExceeded" ->
          `RequestLimitExceeded (Json_deserializers.request_limit_exceeded_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : discover_instances_revision_request) -> [])
      ~input_serializer:(fun (request : discover_instances_revision_request) ->
        Json_serializers.discover_instances_revision_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.DiscoverInstancesRevision" ~service
      ~output_deserializer:Json_deserializers.discover_instances_revision_response_of_yojson
      ~error_deserializer

  let request context (request : discover_instances_revision_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : discover_instances_revision_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstance = struct
  let error_to_string = function
    | `InstanceNotFound _ -> "com.amazonaws.servicediscovery#InstanceNotFound"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceNotFound" ->
          `InstanceNotFound (Json_deserializers.instance_not_found_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instance_request) -> [])
      ~input_serializer:(fun (request : get_instance_request) ->
        Json_serializers.get_instance_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetInstance" ~service
      ~output_deserializer:Json_deserializers.get_instance_response_of_yojson ~error_deserializer

  let request context (request : get_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstancesHealthStatus = struct
  let error_to_string = function
    | `InstanceNotFound _ -> "com.amazonaws.servicediscovery#InstanceNotFound"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InstanceNotFound" ->
          `InstanceNotFound (Json_deserializers.instance_not_found_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_instances_health_status_request) -> [])
      ~input_serializer:(fun (request : get_instances_health_status_request) ->
        Json_serializers.get_instances_health_status_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetInstancesHealthStatus" ~service
      ~output_deserializer:Json_deserializers.get_instances_health_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_instances_health_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instances_health_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_instances_health_status_request)
          (output : get_instances_health_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_instances_health_status_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetNamespace = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_namespace_request) -> [])
      ~input_serializer:(fun (request : get_namespace_request) ->
        Json_serializers.get_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetNamespace" ~service
      ~output_deserializer:Json_deserializers.get_namespace_response_of_yojson ~error_deserializer

  let request context (request : get_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOperation = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `OperationNotFound _ -> "com.amazonaws.servicediscovery#OperationNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "OperationNotFound" ->
          `OperationNotFound (Json_deserializers.operation_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_operation_request) -> [])
      ~input_serializer:(fun (request : get_operation_request) ->
        Json_serializers.get_operation_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetOperation" ~service
      ~output_deserializer:Json_deserializers.get_operation_response_of_yojson ~error_deserializer

  let request context (request : get_operation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_operation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetService = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_request) -> [])
      ~input_serializer:(fun (request : get_service_request) ->
        Json_serializers.get_service_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetService" ~service
      ~output_deserializer:Json_deserializers.get_service_response_of_yojson ~error_deserializer

  let request context (request : get_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceAttributes = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_service_attributes_request) -> [])
      ~input_serializer:(fun (request : get_service_attributes_request) ->
        Json_serializers.get_service_attributes_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.GetServiceAttributes" ~service
      ~output_deserializer:Json_deserializers.get_service_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : get_service_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListInstances = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_instances_request) -> [])
      ~input_serializer:(fun (request : list_instances_request) ->
        Json_serializers.list_instances_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.ListInstances" ~service
      ~output_deserializer:Json_deserializers.list_instances_response_of_yojson ~error_deserializer

  let request context (request : list_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instances_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instances_request) (output : list_instances_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_instances_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListNamespaces = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_namespaces_request) -> [])
      ~input_serializer:(fun (request : list_namespaces_request) ->
        Json_serializers.list_namespaces_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.ListNamespaces" ~service
      ~output_deserializer:Json_deserializers.list_namespaces_response_of_yojson ~error_deserializer

  let request context (request : list_namespaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_namespaces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_namespaces_request) (output : list_namespaces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_namespaces_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListOperations = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_operations_request) -> [])
      ~input_serializer:(fun (request : list_operations_request) ->
        Json_serializers.list_operations_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.ListOperations" ~service
      ~output_deserializer:Json_deserializers.list_operations_response_of_yojson ~error_deserializer

  let request context (request : list_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_operations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_operations_request) (output : list_operations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_operations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListServices = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_request) -> [])
      ~input_serializer:(fun (request : list_services_request) ->
        Json_serializers.list_services_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.ListServices" ~service
      ~output_deserializer:Json_deserializers.list_services_response_of_yojson ~error_deserializer

  let request context (request : list_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_request) (output : list_services_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceNotFoundException _ -> "com.amazonaws.servicediscovery#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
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
      ~shape_name:"Route53AutoNaming_v20170314.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterInstance = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | `ResourceLimitExceeded _ -> "com.amazonaws.servicediscovery#ResourceLimitExceeded"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _, "ResourceLimitExceeded" ->
          `ResourceLimitExceeded (Json_deserializers.resource_limit_exceeded_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_instance_request) -> [])
      ~input_serializer:(fun (request : register_instance_request) ->
        Json_serializers.register_instance_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.RegisterInstance" ~service
      ~output_deserializer:Json_deserializers.register_instance_response_of_yojson
      ~error_deserializer

  let request context (request : register_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceNotFoundException _ -> "com.amazonaws.servicediscovery#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.servicediscovery#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~shape_name:"Route53AutoNaming_v20170314.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ResourceNotFoundException _ -> "com.amazonaws.servicediscovery#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHttpNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_http_namespace_request) -> [])
      ~input_serializer:(fun (request : update_http_namespace_request) ->
        Json_serializers.update_http_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdateHttpNamespace" ~service
      ~output_deserializer:Json_deserializers.update_http_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : update_http_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_http_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInstanceCustomHealthStatus = struct
  let error_to_string = function
    | `CustomHealthNotFound _ -> "com.amazonaws.servicediscovery#CustomHealthNotFound"
    | `InstanceNotFound _ -> "com.amazonaws.servicediscovery#InstanceNotFound"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomHealthNotFound" ->
          `CustomHealthNotFound (Json_deserializers.custom_health_not_found_of_yojson tree path)
      | _, "InstanceNotFound" ->
          `InstanceNotFound (Json_deserializers.instance_not_found_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_instance_custom_health_status_request) -> [])
      ~input_serializer:(fun (request : update_instance_custom_health_status_request) ->
        Json_serializers.update_instance_custom_health_status_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdateInstanceCustomHealthStatus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_instance_custom_health_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_instance_custom_health_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePrivateDnsNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_private_dns_namespace_request) -> [])
      ~input_serializer:(fun (request : update_private_dns_namespace_request) ->
        Json_serializers.update_private_dns_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdatePrivateDnsNamespace" ~service
      ~output_deserializer:Json_deserializers.update_private_dns_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : update_private_dns_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_private_dns_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePublicDnsNamespace = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `NamespaceNotFound _ -> "com.amazonaws.servicediscovery#NamespaceNotFound"
    | `ResourceInUse _ -> "com.amazonaws.servicediscovery#ResourceInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "NamespaceNotFound" ->
          `NamespaceNotFound (Json_deserializers.namespace_not_found_of_yojson tree path)
      | _, "ResourceInUse" ->
          `ResourceInUse (Json_deserializers.resource_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_public_dns_namespace_request) -> [])
      ~input_serializer:(fun (request : update_public_dns_namespace_request) ->
        Json_serializers.update_public_dns_namespace_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdatePublicDnsNamespace" ~service
      ~output_deserializer:Json_deserializers.update_public_dns_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : update_public_dns_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_public_dns_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateService = struct
  let error_to_string = function
    | `DuplicateRequest _ -> "com.amazonaws.servicediscovery#DuplicateRequest"
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DuplicateRequest" ->
          `DuplicateRequest (Json_deserializers.duplicate_request_of_yojson tree path)
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_request) -> [])
      ~input_serializer:(fun (request : update_service_request) ->
        Json_serializers.update_service_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdateService" ~service
      ~output_deserializer:Json_deserializers.update_service_response_of_yojson ~error_deserializer

  let request context (request : update_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceAttributes = struct
  let error_to_string = function
    | `InvalidInput _ -> "com.amazonaws.servicediscovery#InvalidInput"
    | `ServiceAttributesLimitExceededException _ ->
        "com.amazonaws.servicediscovery#ServiceAttributesLimitExceededException"
    | `ServiceNotFound _ -> "com.amazonaws.servicediscovery#ServiceNotFound"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInput" -> `InvalidInput (Json_deserializers.invalid_input_of_yojson tree path)
      | _, "ServiceAttributesLimitExceededException" ->
          `ServiceAttributesLimitExceededException
            (Json_deserializers.service_attributes_limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceNotFound" ->
          `ServiceNotFound (Json_deserializers.service_not_found_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_attributes_request) -> [])
      ~input_serializer:(fun (request : update_service_attributes_request) ->
        Json_serializers.update_service_attributes_request_to_yojson request)
      ~shape_name:"Route53AutoNaming_v20170314.UpdateServiceAttributes" ~service
      ~output_deserializer:Json_deserializers.update_service_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : update_service_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end
