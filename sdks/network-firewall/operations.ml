open Types
open Service_metadata

module AcceptNetworkFirewallTransitGatewayAttachment = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_network_firewall_transit_gateway_attachment_request) -> [])
      ~input_serializer:(fun
          (request : accept_network_firewall_transit_gateway_attachment_request) ->
        Json_serializers.accept_network_firewall_transit_gateway_attachment_request_to_yojson
          request)
      ~shape_name:"NetworkFirewall_20201112.AcceptNetworkFirewallTransitGatewayAttachment" ~service
      ~output_deserializer:
        Json_deserializers.accept_network_firewall_transit_gateway_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : accept_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : accept_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateAvailabilityZones = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_availability_zones_request) -> [])
      ~input_serializer:(fun (request : associate_availability_zones_request) ->
        Json_serializers.associate_availability_zones_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.AssociateAvailabilityZones" ~service
      ~output_deserializer:Json_deserializers.associate_availability_zones_response_of_yojson
      ~error_deserializer

  let request context (request : associate_availability_zones_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_availability_zones_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateFirewallPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_firewall_policy_request) -> [])
      ~input_serializer:(fun (request : associate_firewall_policy_request) ->
        Json_serializers.associate_firewall_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.AssociateFirewallPolicy" ~service
      ~output_deserializer:Json_deserializers.associate_firewall_policy_response_of_yojson
      ~error_deserializer

  let request context (request : associate_firewall_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_firewall_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateSubnets = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_subnets_request) -> [])
      ~input_serializer:(fun (request : associate_subnets_request) ->
        Json_serializers.associate_subnets_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.AssociateSubnets" ~service
      ~output_deserializer:Json_deserializers.associate_subnets_response_of_yojson
      ~error_deserializer

  let request context (request : associate_subnets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_subnets_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachRuleGroupsToProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : attach_rule_groups_to_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : attach_rule_groups_to_proxy_configuration_request) ->
        Json_serializers.attach_rule_groups_to_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.AttachRuleGroupsToProxyConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.attach_rule_groups_to_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : attach_rule_groups_to_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_rule_groups_to_proxy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContainerAssociation = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_container_association_request) -> [])
      ~input_serializer:(fun (request : create_container_association_request) ->
        Json_serializers.create_container_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateContainerAssociation" ~service
      ~output_deserializer:Json_deserializers.create_container_association_response_of_yojson
      ~error_deserializer

  let request context (request : create_container_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_container_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFirewall = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_firewall_request) -> [])
      ~input_serializer:(fun (request : create_firewall_request) ->
        Json_serializers.create_firewall_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateFirewall" ~service
      ~output_deserializer:Json_deserializers.create_firewall_response_of_yojson ~error_deserializer

  let request context (request : create_firewall_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_firewall_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFirewallPolicy = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_firewall_policy_request) -> [])
      ~input_serializer:(fun (request : create_firewall_policy_request) ->
        Json_serializers.create_firewall_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateFirewallPolicy" ~service
      ~output_deserializer:Json_deserializers.create_firewall_policy_response_of_yojson
      ~error_deserializer

  let request context (request : create_firewall_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_firewall_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProxy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_proxy_request) -> [])
      ~input_serializer:(fun (request : create_proxy_request) ->
        Json_serializers.create_proxy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateProxy" ~service
      ~output_deserializer:Json_deserializers.create_proxy_response_of_yojson ~error_deserializer

  let request context (request : create_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : create_proxy_configuration_request) ->
        Json_serializers.create_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateProxyConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_proxy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProxyRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_proxy_rule_group_request) -> [])
      ~input_serializer:(fun (request : create_proxy_rule_group_request) ->
        Json_serializers.create_proxy_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateProxyRuleGroup" ~service
      ~output_deserializer:Json_deserializers.create_proxy_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_proxy_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_proxy_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProxyRules = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_proxy_rules_request) -> [])
      ~input_serializer:(fun (request : create_proxy_rules_request) ->
        Json_serializers.create_proxy_rules_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateProxyRules" ~service
      ~output_deserializer:Json_deserializers.create_proxy_rules_response_of_yojson
      ~error_deserializer

  let request context (request : create_proxy_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_proxy_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRuleGroup = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_rule_group_request) -> [])
      ~input_serializer:(fun (request : create_rule_group_request) ->
        Json_serializers.create_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.create_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTLSInspectionConfiguration = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tls_inspection_configuration_request) -> [])
      ~input_serializer:(fun (request : create_tls_inspection_configuration_request) ->
        Json_serializers.create_tls_inspection_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateTLSInspectionConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_tls_inspection_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEndpointAssociation = struct
  let error_to_string = function
    | `InsufficientCapacityException _ ->
        "com.amazonaws.networkfirewall#InsufficientCapacityException"
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.networkfirewall#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_endpoint_association_request) -> [])
      ~input_serializer:(fun (request : create_vpc_endpoint_association_request) ->
        Json_serializers.create_vpc_endpoint_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.CreateVpcEndpointAssociation" ~service
      ~output_deserializer:Json_deserializers.create_vpc_endpoint_association_response_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContainerAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_container_association_request) -> [])
      ~input_serializer:(fun (request : delete_container_association_request) ->
        Json_serializers.delete_container_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteContainerAssociation" ~service
      ~output_deserializer:Json_deserializers.delete_container_association_response_of_yojson
      ~error_deserializer

  let request context (request : delete_container_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_container_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewall = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_firewall_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_request) ->
        Json_serializers.delete_firewall_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteFirewall" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_response_of_yojson ~error_deserializer

  let request context (request : delete_firewall_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFirewallPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_firewall_policy_request) -> [])
      ~input_serializer:(fun (request : delete_firewall_policy_request) ->
        Json_serializers.delete_firewall_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteFirewallPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_firewall_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_firewall_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_firewall_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkFirewallTransitGatewayAttachment = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_network_firewall_transit_gateway_attachment_request) -> [])
      ~input_serializer:(fun
          (request : delete_network_firewall_transit_gateway_attachment_request) ->
        Json_serializers.delete_network_firewall_transit_gateway_attachment_request_to_yojson
          request)
      ~shape_name:"NetworkFirewall_20201112.DeleteNetworkFirewallTransitGatewayAttachment" ~service
      ~output_deserializer:
        Json_deserializers.delete_network_firewall_transit_gateway_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProxy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_proxy_request) -> [])
      ~input_serializer:(fun (request : delete_proxy_request) ->
        Json_serializers.delete_proxy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteProxy" ~service
      ~output_deserializer:Json_deserializers.delete_proxy_response_of_yojson ~error_deserializer

  let request context (request : delete_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_proxy_configuration_request) ->
        Json_serializers.delete_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteProxyConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_proxy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProxyRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_proxy_rule_group_request) -> [])
      ~input_serializer:(fun (request : delete_proxy_rule_group_request) ->
        Json_serializers.delete_proxy_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteProxyRuleGroup" ~service
      ~output_deserializer:Json_deserializers.delete_proxy_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_proxy_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_proxy_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProxyRules = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_proxy_rules_request) -> [])
      ~input_serializer:(fun (request : delete_proxy_rules_request) ->
        Json_serializers.delete_proxy_rules_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteProxyRules" ~service
      ~output_deserializer:Json_deserializers.delete_proxy_rules_response_of_yojson
      ~error_deserializer

  let request context (request : delete_proxy_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_proxy_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidResourcePolicyException _ ->
        "com.amazonaws.networkfirewall#InvalidResourcePolicyException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidResourcePolicyException" ->
          `InvalidResourcePolicyException
            (Json_deserializers.invalid_resource_policy_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_rule_group_request) -> [])
      ~input_serializer:(fun (request : delete_rule_group_request) ->
        Json_serializers.delete_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteRuleGroup" ~service
      ~output_deserializer:Json_deserializers.delete_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTLSInspectionConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tls_inspection_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_tls_inspection_configuration_request) ->
        Json_serializers.delete_tls_inspection_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteTLSInspectionConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_tls_inspection_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEndpointAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_endpoint_association_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_endpoint_association_request) ->
        Json_serializers.delete_vpc_endpoint_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DeleteVpcEndpointAssociation" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_endpoint_association_response_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContainerAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_container_association_request) -> [])
      ~input_serializer:(fun (request : describe_container_association_request) ->
        Json_serializers.describe_container_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeContainerAssociation" ~service
      ~output_deserializer:Json_deserializers.describe_container_association_response_of_yojson
      ~error_deserializer

  let request context (request : describe_container_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_container_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFirewall = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_firewall_request) -> [])
      ~input_serializer:(fun (request : describe_firewall_request) ->
        Json_serializers.describe_firewall_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeFirewall" ~service
      ~output_deserializer:Json_deserializers.describe_firewall_response_of_yojson
      ~error_deserializer

  let request context (request : describe_firewall_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_firewall_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFirewallMetadata = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_firewall_metadata_request) -> [])
      ~input_serializer:(fun (request : describe_firewall_metadata_request) ->
        Json_serializers.describe_firewall_metadata_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeFirewallMetadata" ~service
      ~output_deserializer:Json_deserializers.describe_firewall_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : describe_firewall_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_firewall_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFirewallPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_firewall_policy_request) -> [])
      ~input_serializer:(fun (request : describe_firewall_policy_request) ->
        Json_serializers.describe_firewall_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeFirewallPolicy" ~service
      ~output_deserializer:Json_deserializers.describe_firewall_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_firewall_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_firewall_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFlowOperation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_flow_operation_request) -> [])
      ~input_serializer:(fun (request : describe_flow_operation_request) ->
        Json_serializers.describe_flow_operation_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeFlowOperation" ~service
      ~output_deserializer:Json_deserializers.describe_flow_operation_response_of_yojson
      ~error_deserializer

  let request context (request : describe_flow_operation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_flow_operation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLoggingConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_logging_configuration_request) ->
        Json_serializers.describe_logging_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProxy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_proxy_request) -> [])
      ~input_serializer:(fun (request : describe_proxy_request) ->
        Json_serializers.describe_proxy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeProxy" ~service
      ~output_deserializer:Json_deserializers.describe_proxy_response_of_yojson ~error_deserializer

  let request context (request : describe_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_proxy_configuration_request) ->
        Json_serializers.describe_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeProxyConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_proxy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProxyRule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_proxy_rule_request) -> [])
      ~input_serializer:(fun (request : describe_proxy_rule_request) ->
        Json_serializers.describe_proxy_rule_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeProxyRule" ~service
      ~output_deserializer:Json_deserializers.describe_proxy_rule_response_of_yojson
      ~error_deserializer

  let request context (request : describe_proxy_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_proxy_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProxyRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_proxy_rule_group_request) -> [])
      ~input_serializer:(fun (request : describe_proxy_rule_group_request) ->
        Json_serializers.describe_proxy_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeProxyRuleGroup" ~service
      ~output_deserializer:Json_deserializers.describe_proxy_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_proxy_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_proxy_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_policy_request) -> [])
      ~input_serializer:(fun (request : describe_resource_policy_request) ->
        Json_serializers.describe_resource_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_rule_group_request) -> [])
      ~input_serializer:(fun (request : describe_rule_group_request) ->
        Json_serializers.describe_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeRuleGroup" ~service
      ~output_deserializer:Json_deserializers.describe_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRuleGroupMetadata = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_rule_group_metadata_request) -> [])
      ~input_serializer:(fun (request : describe_rule_group_metadata_request) ->
        Json_serializers.describe_rule_group_metadata_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeRuleGroupMetadata" ~service
      ~output_deserializer:Json_deserializers.describe_rule_group_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : describe_rule_group_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rule_group_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRuleGroupSummary = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_rule_group_summary_request) -> [])
      ~input_serializer:(fun (request : describe_rule_group_summary_request) ->
        Json_serializers.describe_rule_group_summary_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeRuleGroupSummary" ~service
      ~output_deserializer:Json_deserializers.describe_rule_group_summary_response_of_yojson
      ~error_deserializer

  let request context (request : describe_rule_group_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rule_group_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTLSInspectionConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tls_inspection_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_tls_inspection_configuration_request) ->
        Json_serializers.describe_tls_inspection_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeTLSInspectionConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.describe_tls_inspection_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_association_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_association_request) ->
        Json_serializers.describe_vpc_endpoint_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DescribeVpcEndpointAssociation" ~service
      ~output_deserializer:Json_deserializers.describe_vpc_endpoint_association_response_of_yojson
      ~error_deserializer

  let request context (request : describe_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachRuleGroupsFromProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detach_rule_groups_from_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : detach_rule_groups_from_proxy_configuration_request) ->
        Json_serializers.detach_rule_groups_from_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DetachRuleGroupsFromProxyConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.detach_rule_groups_from_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : detach_rule_groups_from_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_rule_groups_from_proxy_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateAvailabilityZones = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_availability_zones_request) -> [])
      ~input_serializer:(fun (request : disassociate_availability_zones_request) ->
        Json_serializers.disassociate_availability_zones_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DisassociateAvailabilityZones" ~service
      ~output_deserializer:Json_deserializers.disassociate_availability_zones_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_availability_zones_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_availability_zones_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateSubnets = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidOperationException _ -> "com.amazonaws.networkfirewall#InvalidOperationException"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_subnets_request) -> [])
      ~input_serializer:(fun (request : disassociate_subnets_request) ->
        Json_serializers.disassociate_subnets_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.DisassociateSubnets" ~service
      ~output_deserializer:Json_deserializers.disassociate_subnets_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_subnets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_subnets_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAnalysisReportResults = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_analysis_report_results_request) -> [])
      ~input_serializer:(fun (request : get_analysis_report_results_request) ->
        Json_serializers.get_analysis_report_results_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.GetAnalysisReportResults" ~service
      ~output_deserializer:Json_deserializers.get_analysis_report_results_response_of_yojson
      ~error_deserializer

  let request context (request : get_analysis_report_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_analysis_report_results_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_analysis_report_results_request)
          (output : get_analysis_report_results_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_analysis_report_results_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_analysis_report_results_response) =
    match output.analysis_report_results with Some items -> items | None -> []
end

module ListAnalysisReports = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_analysis_reports_request) -> [])
      ~input_serializer:(fun (request : list_analysis_reports_request) ->
        Json_serializers.list_analysis_reports_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListAnalysisReports" ~service
      ~output_deserializer:Json_deserializers.list_analysis_reports_response_of_yojson
      ~error_deserializer

  let request context (request : list_analysis_reports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_analysis_reports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_analysis_reports_request) (output : list_analysis_reports_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_analysis_reports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_analysis_reports_response) =
    match output.analysis_reports with Some items -> items | None -> []
end

module ListContainerAssociations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_container_associations_request) -> [])
      ~input_serializer:(fun (request : list_container_associations_request) ->
        Json_serializers.list_container_associations_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListContainerAssociations" ~service
      ~output_deserializer:Json_deserializers.list_container_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_container_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_container_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_container_associations_request)
          (output : list_container_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_container_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_container_associations_response) =
    match output.container_associations with Some items -> items | None -> []
end

module ListFirewallPolicies = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_firewall_policies_request) -> [])
      ~input_serializer:(fun (request : list_firewall_policies_request) ->
        Json_serializers.list_firewall_policies_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListFirewallPolicies" ~service
      ~output_deserializer:Json_deserializers.list_firewall_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_firewall_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewall_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewall_policies_request) (output : list_firewall_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewall_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewall_policies_response) =
    match output.firewall_policies with Some items -> items | None -> []
end

module ListFirewalls = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_firewalls_request) -> [])
      ~input_serializer:(fun (request : list_firewalls_request) ->
        Json_serializers.list_firewalls_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListFirewalls" ~service
      ~output_deserializer:Json_deserializers.list_firewalls_response_of_yojson ~error_deserializer

  let request context (request : list_firewalls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_firewalls_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_firewalls_request) (output : list_firewalls_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_firewalls_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_firewalls_response) =
    match output.firewalls with Some items -> items | None -> []
end

module ListFlowOperationResults = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flow_operation_results_request) -> [])
      ~input_serializer:(fun (request : list_flow_operation_results_request) ->
        Json_serializers.list_flow_operation_results_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListFlowOperationResults" ~service
      ~output_deserializer:Json_deserializers.list_flow_operation_results_response_of_yojson
      ~error_deserializer

  let request context (request : list_flow_operation_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flow_operation_results_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flow_operation_results_request)
          (output : list_flow_operation_results_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flow_operation_results_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_flow_operation_results_response) =
    match output.flows with Some items -> items | None -> []
end

module ListFlowOperations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flow_operations_request) -> [])
      ~input_serializer:(fun (request : list_flow_operations_request) ->
        Json_serializers.list_flow_operations_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListFlowOperations" ~service
      ~output_deserializer:Json_deserializers.list_flow_operations_response_of_yojson
      ~error_deserializer

  let request context (request : list_flow_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flow_operations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flow_operations_request) (output : list_flow_operations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flow_operations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_flow_operations_response) =
    match output.flow_operations with Some items -> items | None -> []
end

module ListProxies = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_proxies_request) -> [])
      ~input_serializer:(fun (request : list_proxies_request) ->
        Json_serializers.list_proxies_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListProxies" ~service
      ~output_deserializer:Json_deserializers.list_proxies_response_of_yojson ~error_deserializer

  let request context (request : list_proxies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_proxies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_proxies_request) (output : list_proxies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_proxies_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_proxies_response) =
    match output.proxies with Some items -> items | None -> []
end

module ListProxyConfigurations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_proxy_configurations_request) -> [])
      ~input_serializer:(fun (request : list_proxy_configurations_request) ->
        Json_serializers.list_proxy_configurations_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListProxyConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_proxy_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_proxy_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_proxy_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_proxy_configurations_request)
          (output : list_proxy_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_proxy_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_proxy_configurations_response) =
    match output.proxy_configurations with Some items -> items | None -> []
end

module ListProxyRuleGroups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_proxy_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_proxy_rule_groups_request) ->
        Json_serializers.list_proxy_rule_groups_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListProxyRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_proxy_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_proxy_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_proxy_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_proxy_rule_groups_request) (output : list_proxy_rule_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_proxy_rule_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_proxy_rule_groups_response) =
    match output.proxy_rule_groups with Some items -> items | None -> []
end

module ListRuleGroups = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_rule_groups_request) -> [])
      ~input_serializer:(fun (request : list_rule_groups_request) ->
        Json_serializers.list_rule_groups_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListRuleGroups" ~service
      ~output_deserializer:Json_deserializers.list_rule_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rule_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rule_groups_request) (output : list_rule_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rule_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rule_groups_response) =
    match output.rule_groups with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match output.tags with Some items -> items | None -> []
end

module ListTLSInspectionConfigurations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tls_inspection_configurations_request) -> [])
      ~input_serializer:(fun (request : list_tls_inspection_configurations_request) ->
        Json_serializers.list_tls_inspection_configurations_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListTLSInspectionConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_tls_inspection_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_tls_inspection_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tls_inspection_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tls_inspection_configurations_request)
          (output : list_tls_inspection_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tls_inspection_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tls_inspection_configurations_response) =
    match output.tls_inspection_configurations with Some items -> items | None -> []
end

module ListVpcEndpointAssociations = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vpc_endpoint_associations_request) -> [])
      ~input_serializer:(fun (request : list_vpc_endpoint_associations_request) ->
        Json_serializers.list_vpc_endpoint_associations_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.ListVpcEndpointAssociations" ~service
      ~output_deserializer:Json_deserializers.list_vpc_endpoint_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_vpc_endpoint_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vpc_endpoint_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vpc_endpoint_associations_request)
          (output : list_vpc_endpoint_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vpc_endpoint_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_vpc_endpoint_associations_response) =
    match output.vpc_endpoint_associations with Some items -> items | None -> []
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidResourcePolicyException _ ->
        "com.amazonaws.networkfirewall#InvalidResourcePolicyException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidResourcePolicyException" ->
          `InvalidResourcePolicyException
            (Json_deserializers.invalid_resource_policy_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectNetworkFirewallTransitGatewayAttachment = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_network_firewall_transit_gateway_attachment_request) -> [])
      ~input_serializer:(fun
          (request : reject_network_firewall_transit_gateway_attachment_request) ->
        Json_serializers.reject_network_firewall_transit_gateway_attachment_request_to_yojson
          request)
      ~shape_name:"NetworkFirewall_20201112.RejectNetworkFirewallTransitGatewayAttachment" ~service
      ~output_deserializer:
        Json_deserializers.reject_network_firewall_transit_gateway_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : reject_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : reject_network_firewall_transit_gateway_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartAnalysisReport = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_analysis_report_request) -> [])
      ~input_serializer:(fun (request : start_analysis_report_request) ->
        Json_serializers.start_analysis_report_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.StartAnalysisReport" ~service
      ~output_deserializer:Json_deserializers.start_analysis_report_response_of_yojson
      ~error_deserializer

  let request context (request : start_analysis_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_analysis_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFlowCapture = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_flow_capture_request) -> [])
      ~input_serializer:(fun (request : start_flow_capture_request) ->
        Json_serializers.start_flow_capture_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.StartFlowCapture" ~service
      ~output_deserializer:Json_deserializers.start_flow_capture_response_of_yojson
      ~error_deserializer

  let request context (request : start_flow_capture_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_flow_capture_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFlowFlush = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_flow_flush_request) -> [])
      ~input_serializer:(fun (request : start_flow_flush_request) ->
        Json_serializers.start_flow_flush_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.StartFlowFlush" ~service
      ~output_deserializer:Json_deserializers.start_flow_flush_response_of_yojson
      ~error_deserializer

  let request context (request : start_flow_flush_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_flow_flush_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAvailabilityZoneChangeProtection = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ResourceOwnerCheckException _ -> "com.amazonaws.networkfirewall#ResourceOwnerCheckException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceOwnerCheckException" ->
          `ResourceOwnerCheckException
            (Json_deserializers.resource_owner_check_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_availability_zone_change_protection_request) -> [])
      ~input_serializer:(fun (request : update_availability_zone_change_protection_request) ->
        Json_serializers.update_availability_zone_change_protection_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateAvailabilityZoneChangeProtection" ~service
      ~output_deserializer:
        Json_deserializers.update_availability_zone_change_protection_response_of_yojson
      ~error_deserializer

  let request context (request : update_availability_zone_change_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_availability_zone_change_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerAssociation = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_association_request) -> [])
      ~input_serializer:(fun (request : update_container_association_request) ->
        Json_serializers.update_container_association_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateContainerAssociation" ~service
      ~output_deserializer:Json_deserializers.update_container_association_response_of_yojson
      ~error_deserializer

  let request context (request : update_container_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallAnalysisSettings = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_analysis_settings_request) -> [])
      ~input_serializer:(fun (request : update_firewall_analysis_settings_request) ->
        Json_serializers.update_firewall_analysis_settings_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallAnalysisSettings" ~service
      ~output_deserializer:Json_deserializers.update_firewall_analysis_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_analysis_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_analysis_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallDeleteProtection = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ResourceOwnerCheckException _ -> "com.amazonaws.networkfirewall#ResourceOwnerCheckException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceOwnerCheckException" ->
          `ResourceOwnerCheckException
            (Json_deserializers.resource_owner_check_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_delete_protection_request) -> [])
      ~input_serializer:(fun (request : update_firewall_delete_protection_request) ->
        Json_serializers.update_firewall_delete_protection_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallDeleteProtection" ~service
      ~output_deserializer:Json_deserializers.update_firewall_delete_protection_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_delete_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_delete_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallDescription = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_description_request) -> [])
      ~input_serializer:(fun (request : update_firewall_description_request) ->
        Json_serializers.update_firewall_description_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallDescription" ~service
      ~output_deserializer:Json_deserializers.update_firewall_description_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_description_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_description_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallEncryptionConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ResourceOwnerCheckException _ -> "com.amazonaws.networkfirewall#ResourceOwnerCheckException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceOwnerCheckException" ->
          `ResourceOwnerCheckException
            (Json_deserializers.resource_owner_check_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_encryption_configuration_request) -> [])
      ~input_serializer:(fun (request : update_firewall_encryption_configuration_request) ->
        Json_serializers.update_firewall_encryption_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallEncryptionConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.update_firewall_encryption_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_encryption_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_encryption_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallPolicy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_policy_request) -> [])
      ~input_serializer:(fun (request : update_firewall_policy_request) ->
        Json_serializers.update_firewall_policy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallPolicy" ~service
      ~output_deserializer:Json_deserializers.update_firewall_policy_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFirewallPolicyChangeProtection = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ResourceOwnerCheckException _ -> "com.amazonaws.networkfirewall#ResourceOwnerCheckException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceOwnerCheckException" ->
          `ResourceOwnerCheckException
            (Json_deserializers.resource_owner_check_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_firewall_policy_change_protection_request) -> [])
      ~input_serializer:(fun (request : update_firewall_policy_change_protection_request) ->
        Json_serializers.update_firewall_policy_change_protection_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateFirewallPolicyChangeProtection" ~service
      ~output_deserializer:
        Json_deserializers.update_firewall_policy_change_protection_response_of_yojson
      ~error_deserializer

  let request context (request : update_firewall_policy_change_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_firewall_policy_change_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLoggingConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `LogDestinationPermissionException _ ->
        "com.amazonaws.networkfirewall#LogDestinationPermissionException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "LogDestinationPermissionException" ->
          `LogDestinationPermissionException
            (Json_deserializers.log_destination_permission_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_logging_configuration_request) -> [])
      ~input_serializer:(fun (request : update_logging_configuration_request) ->
        Json_serializers.update_logging_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateLoggingConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_logging_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProxy = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.networkfirewall#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_proxy_request) -> [])
      ~input_serializer:(fun (request : update_proxy_request) ->
        Json_serializers.update_proxy_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateProxy" ~service
      ~output_deserializer:Json_deserializers.update_proxy_response_of_yojson ~error_deserializer

  let request context (request : update_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProxyConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_proxy_configuration_request) -> [])
      ~input_serializer:(fun (request : update_proxy_configuration_request) ->
        Json_serializers.update_proxy_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateProxyConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_proxy_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_proxy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_proxy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProxyRule = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_proxy_rule_request) -> [])
      ~input_serializer:(fun (request : update_proxy_rule_request) ->
        Json_serializers.update_proxy_rule_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateProxyRule" ~service
      ~output_deserializer:Json_deserializers.update_proxy_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_proxy_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_proxy_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProxyRuleGroupPriorities = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_proxy_rule_group_priorities_request) -> [])
      ~input_serializer:(fun (request : update_proxy_rule_group_priorities_request) ->
        Json_serializers.update_proxy_rule_group_priorities_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateProxyRuleGroupPriorities" ~service
      ~output_deserializer:Json_deserializers.update_proxy_rule_group_priorities_response_of_yojson
      ~error_deserializer

  let request context (request : update_proxy_rule_group_priorities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_proxy_rule_group_priorities_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProxyRulePriorities = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_proxy_rule_priorities_request) -> [])
      ~input_serializer:(fun (request : update_proxy_rule_priorities_request) ->
        Json_serializers.update_proxy_rule_priorities_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateProxyRulePriorities" ~service
      ~output_deserializer:Json_deserializers.update_proxy_rule_priorities_response_of_yojson
      ~error_deserializer

  let request context (request : update_proxy_rule_priorities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_proxy_rule_priorities_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleGroup = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_rule_group_request) -> [])
      ~input_serializer:(fun (request : update_rule_group_request) ->
        Json_serializers.update_rule_group_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateRuleGroup" ~service
      ~output_deserializer:Json_deserializers.update_rule_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_rule_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSubnetChangeProtection = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ResourceOwnerCheckException _ -> "com.amazonaws.networkfirewall#ResourceOwnerCheckException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceOwnerCheckException" ->
          `ResourceOwnerCheckException
            (Json_deserializers.resource_owner_check_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_subnet_change_protection_request) -> [])
      ~input_serializer:(fun (request : update_subnet_change_protection_request) ->
        Json_serializers.update_subnet_change_protection_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateSubnetChangeProtection" ~service
      ~output_deserializer:Json_deserializers.update_subnet_change_protection_response_of_yojson
      ~error_deserializer

  let request context (request : update_subnet_change_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_subnet_change_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTLSInspectionConfiguration = struct
  let error_to_string = function
    | `InternalServerError _ -> "com.amazonaws.networkfirewall#InternalServerError"
    | `InvalidRequestException _ -> "com.amazonaws.networkfirewall#InvalidRequestException"
    | `InvalidTokenException _ -> "com.amazonaws.networkfirewall#InvalidTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.networkfirewall#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.networkfirewall#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidTokenException" ->
          `InvalidTokenException (Json_deserializers.invalid_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_tls_inspection_configuration_request) -> [])
      ~input_serializer:(fun (request : update_tls_inspection_configuration_request) ->
        Json_serializers.update_tls_inspection_configuration_request_to_yojson request)
      ~shape_name:"NetworkFirewall_20201112.UpdateTLSInspectionConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_tls_inspection_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_tls_inspection_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end
