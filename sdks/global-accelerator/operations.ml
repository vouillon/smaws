open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointAlreadyExistsException of endpoint_already_exists_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception
    | `ByoipCidrNotFoundException of byoip_cidr_not_found_exception
    | `IncorrectCidrStateException of incorrect_cidr_state_exception
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `EndpointGroupAlreadyExistsException of endpoint_group_already_exists_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `AcceleratorNotDisabledException of accelerator_not_disabled_exception
    | `AssociatedListenerFoundException of associated_listener_found_exception
    | `AttachmentNotFoundException of attachment_not_found_exception
    | `AssociatedEndpointGroupFoundException of associated_endpoint_group_found_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `EndpointNotFoundException of endpoint_not_found_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.globalaccelerator#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.globalaccelerator#ConflictException"
    | `EndpointAlreadyExistsException _ ->
        "com.amazonaws.globalaccelerator#EndpointAlreadyExistsException"
    | `EndpointGroupNotFoundException _ ->
        "com.amazonaws.globalaccelerator#EndpointGroupNotFoundException"
    | `InternalServiceErrorException _ ->
        "com.amazonaws.globalaccelerator#InternalServiceErrorException"
    | `InvalidArgumentException _ -> "com.amazonaws.globalaccelerator#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.globalaccelerator#LimitExceededException"
    | `TransactionInProgressException _ ->
        "com.amazonaws.globalaccelerator#TransactionInProgressException"
    | `ByoipCidrNotFoundException _ -> "com.amazonaws.globalaccelerator#ByoipCidrNotFoundException"
    | `IncorrectCidrStateException _ ->
        "com.amazonaws.globalaccelerator#IncorrectCidrStateException"
    | `AcceleratorNotFoundException _ ->
        "com.amazonaws.globalaccelerator#AcceleratorNotFoundException"
    | `EndpointGroupAlreadyExistsException _ ->
        "com.amazonaws.globalaccelerator#EndpointGroupAlreadyExistsException"
    | `InvalidPortRangeException _ -> "com.amazonaws.globalaccelerator#InvalidPortRangeException"
    | `ListenerNotFoundException _ -> "com.amazonaws.globalaccelerator#ListenerNotFoundException"
    | `AcceleratorNotDisabledException _ ->
        "com.amazonaws.globalaccelerator#AcceleratorNotDisabledException"
    | `AssociatedListenerFoundException _ ->
        "com.amazonaws.globalaccelerator#AssociatedListenerFoundException"
    | `AttachmentNotFoundException _ ->
        "com.amazonaws.globalaccelerator#AttachmentNotFoundException"
    | `AssociatedEndpointGroupFoundException _ ->
        "com.amazonaws.globalaccelerator#AssociatedEndpointGroupFoundException"
    | `InvalidNextTokenException _ -> "com.amazonaws.globalaccelerator#InvalidNextTokenException"
    | `EndpointNotFoundException _ -> "com.amazonaws.globalaccelerator#EndpointNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EndpointAlreadyExistsException" ->
          `EndpointAlreadyExistsException
            (Json_deserializers.endpoint_already_exists_exception_of_yojson tree path)
      | _, "EndpointGroupNotFoundException" ->
          `EndpointGroupNotFoundException
            (Json_deserializers.endpoint_group_not_found_exception_of_yojson tree path)
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TransactionInProgressException" ->
          `TransactionInProgressException
            (Json_deserializers.transaction_in_progress_exception_of_yojson tree path)
      | _, "ByoipCidrNotFoundException" ->
          `ByoipCidrNotFoundException
            (Json_deserializers.byoip_cidr_not_found_exception_of_yojson tree path)
      | _, "IncorrectCidrStateException" ->
          `IncorrectCidrStateException
            (Json_deserializers.incorrect_cidr_state_exception_of_yojson tree path)
      | _, "AcceleratorNotFoundException" ->
          `AcceleratorNotFoundException
            (Json_deserializers.accelerator_not_found_exception_of_yojson tree path)
      | _, "EndpointGroupAlreadyExistsException" ->
          `EndpointGroupAlreadyExistsException
            (Json_deserializers.endpoint_group_already_exists_exception_of_yojson tree path)
      | _, "InvalidPortRangeException" ->
          `InvalidPortRangeException
            (Json_deserializers.invalid_port_range_exception_of_yojson tree path)
      | _, "ListenerNotFoundException" ->
          `ListenerNotFoundException
            (Json_deserializers.listener_not_found_exception_of_yojson tree path)
      | _, "AcceleratorNotDisabledException" ->
          `AcceleratorNotDisabledException
            (Json_deserializers.accelerator_not_disabled_exception_of_yojson tree path)
      | _, "AssociatedListenerFoundException" ->
          `AssociatedListenerFoundException
            (Json_deserializers.associated_listener_found_exception_of_yojson tree path)
      | _, "AttachmentNotFoundException" ->
          `AttachmentNotFoundException
            (Json_deserializers.attachment_not_found_exception_of_yojson tree path)
      | _, "AssociatedEndpointGroupFoundException" ->
          `AssociatedEndpointGroupFoundException
            (Json_deserializers.associated_endpoint_group_found_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "EndpointNotFoundException" ->
          `EndpointNotFoundException
            (Json_deserializers.endpoint_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddCustomRoutingEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointAlreadyExistsException of endpoint_already_exists_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_custom_routing_endpoints_request) -> [])
      ~input_serializer:(fun (request : add_custom_routing_endpoints_request) ->
        Json_serializers.add_custom_routing_endpoints_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.AddCustomRoutingEndpoints" ~service
      ~output_deserializer:Json_deserializers.add_custom_routing_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : add_custom_routing_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_custom_routing_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_endpoints_request) -> [])
      ~input_serializer:(fun (request : add_endpoints_request) ->
        Json_serializers.add_endpoints_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.AddEndpoints" ~service
      ~output_deserializer:Json_deserializers.add_endpoints_response_of_yojson ~error_deserializer

  let request context (request : add_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdvertiseByoipCidr = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ByoipCidrNotFoundException of byoip_cidr_not_found_exception
    | `IncorrectCidrStateException of incorrect_cidr_state_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : advertise_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : advertise_byoip_cidr_request) ->
        Json_serializers.advertise_byoip_cidr_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.AdvertiseByoipCidr" ~service
      ~output_deserializer:Json_deserializers.advertise_byoip_cidr_response_of_yojson
      ~error_deserializer

  let request context (request : advertise_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : advertise_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module AllowCustomRoutingTraffic = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : allow_custom_routing_traffic_request) -> [])
      ~input_serializer:(fun (request : allow_custom_routing_traffic_request) ->
        Json_serializers.allow_custom_routing_traffic_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.AllowCustomRoutingTraffic" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : allow_custom_routing_traffic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : allow_custom_routing_traffic_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_accelerator_request) -> [])
      ~input_serializer:(fun (request : create_accelerator_request) ->
        Json_serializers.create_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateAccelerator" ~service
      ~output_deserializer:Json_deserializers.create_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : create_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCrossAccountAttachment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cross_account_attachment_request) -> [])
      ~input_serializer:(fun (request : create_cross_account_attachment_request) ->
        Json_serializers.create_cross_account_attachment_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateCrossAccountAttachment" ~service
      ~output_deserializer:Json_deserializers.create_cross_account_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : create_cross_account_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cross_account_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomRoutingAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_routing_accelerator_request) -> [])
      ~input_serializer:(fun (request : create_custom_routing_accelerator_request) ->
        Json_serializers.create_custom_routing_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateCustomRoutingAccelerator" ~service
      ~output_deserializer:Json_deserializers.create_custom_routing_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : create_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomRoutingEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `EndpointGroupAlreadyExistsException of endpoint_group_already_exists_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_routing_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : create_custom_routing_endpoint_group_request) ->
        Json_serializers.create_custom_routing_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateCustomRoutingEndpointGroup" ~service
      ~output_deserializer:
        Json_deserializers.create_custom_routing_endpoint_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomRoutingListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_routing_listener_request) -> [])
      ~input_serializer:(fun (request : create_custom_routing_listener_request) ->
        Json_serializers.create_custom_routing_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateCustomRoutingListener" ~service
      ~output_deserializer:Json_deserializers.create_custom_routing_listener_response_of_yojson
      ~error_deserializer

  let request context (request : create_custom_routing_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_routing_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `EndpointGroupAlreadyExistsException of endpoint_group_already_exists_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : create_endpoint_group_request) ->
        Json_serializers.create_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateEndpointGroup" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_listener_request) -> [])
      ~input_serializer:(fun (request : create_listener_request) ->
        Json_serializers.create_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.CreateListener" ~service
      ~output_deserializer:Json_deserializers.create_listener_response_of_yojson ~error_deserializer

  let request context (request : create_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotDisabledException of accelerator_not_disabled_exception
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AssociatedListenerFoundException of associated_listener_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_accelerator_request) -> [])
      ~input_serializer:(fun (request : delete_accelerator_request) ->
        Json_serializers.delete_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteAccelerator" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCrossAccountAttachment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AttachmentNotFoundException of attachment_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cross_account_attachment_request) -> [])
      ~input_serializer:(fun (request : delete_cross_account_attachment_request) ->
        Json_serializers.delete_cross_account_attachment_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteCrossAccountAttachment" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_cross_account_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cross_account_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomRoutingAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotDisabledException of accelerator_not_disabled_exception
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AssociatedListenerFoundException of associated_listener_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_routing_accelerator_request) -> [])
      ~input_serializer:(fun (request : delete_custom_routing_accelerator_request) ->
        Json_serializers.delete_custom_routing_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteCustomRoutingAccelerator" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomRoutingEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_routing_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : delete_custom_routing_endpoint_group_request) ->
        Json_serializers.delete_custom_routing_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteCustomRoutingEndpointGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomRoutingListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociatedEndpointGroupFoundException of associated_endpoint_group_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_routing_listener_request) -> [])
      ~input_serializer:(fun (request : delete_custom_routing_listener_request) ->
        Json_serializers.delete_custom_routing_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteCustomRoutingListener" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_custom_routing_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_routing_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : delete_endpoint_group_request) ->
        Json_serializers.delete_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteEndpointGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AssociatedEndpointGroupFoundException of associated_endpoint_group_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_listener_request) -> [])
      ~input_serializer:(fun (request : delete_listener_request) ->
        Json_serializers.delete_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeleteListener" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module DenyCustomRoutingTraffic = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deny_custom_routing_traffic_request) -> [])
      ~input_serializer:(fun (request : deny_custom_routing_traffic_request) ->
        Json_serializers.deny_custom_routing_traffic_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DenyCustomRoutingTraffic" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deny_custom_routing_traffic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deny_custom_routing_traffic_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprovisionByoipCidr = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ByoipCidrNotFoundException of byoip_cidr_not_found_exception
    | `IncorrectCidrStateException of incorrect_cidr_state_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprovision_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : deprovision_byoip_cidr_request) ->
        Json_serializers.deprovision_byoip_cidr_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DeprovisionByoipCidr" ~service
      ~output_deserializer:Json_deserializers.deprovision_byoip_cidr_response_of_yojson
      ~error_deserializer

  let request context (request : deprovision_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprovision_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_accelerator_request) -> [])
      ~input_serializer:(fun (request : describe_accelerator_request) ->
        Json_serializers.describe_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeAccelerator" ~service
      ~output_deserializer:Json_deserializers.describe_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : describe_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAcceleratorAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_accelerator_attributes_request) -> [])
      ~input_serializer:(fun (request : describe_accelerator_attributes_request) ->
        Json_serializers.describe_accelerator_attributes_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeAcceleratorAttributes" ~service
      ~output_deserializer:Json_deserializers.describe_accelerator_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : describe_accelerator_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_accelerator_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCrossAccountAttachment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AttachmentNotFoundException of attachment_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cross_account_attachment_request) -> [])
      ~input_serializer:(fun (request : describe_cross_account_attachment_request) ->
        Json_serializers.describe_cross_account_attachment_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeCrossAccountAttachment" ~service
      ~output_deserializer:Json_deserializers.describe_cross_account_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cross_account_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cross_account_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomRoutingAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_routing_accelerator_request) -> [])
      ~input_serializer:(fun (request : describe_custom_routing_accelerator_request) ->
        Json_serializers.describe_custom_routing_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeCustomRoutingAccelerator" ~service
      ~output_deserializer:Json_deserializers.describe_custom_routing_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomRoutingAcceleratorAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_routing_accelerator_attributes_request) -> [])
      ~input_serializer:(fun (request : describe_custom_routing_accelerator_attributes_request) ->
        Json_serializers.describe_custom_routing_accelerator_attributes_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeCustomRoutingAcceleratorAttributes" ~service
      ~output_deserializer:
        Json_deserializers.describe_custom_routing_accelerator_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_routing_accelerator_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_custom_routing_accelerator_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomRoutingEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_routing_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : describe_custom_routing_endpoint_group_request) ->
        Json_serializers.describe_custom_routing_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeCustomRoutingEndpointGroup" ~service
      ~output_deserializer:
        Json_deserializers.describe_custom_routing_endpoint_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_routing_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomRoutingListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_routing_listener_request) -> [])
      ~input_serializer:(fun (request : describe_custom_routing_listener_request) ->
        Json_serializers.describe_custom_routing_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeCustomRoutingListener" ~service
      ~output_deserializer:Json_deserializers.describe_custom_routing_listener_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_routing_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_routing_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : describe_endpoint_group_request) ->
        Json_serializers.describe_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeEndpointGroup" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_listener_request) -> [])
      ~input_serializer:(fun (request : describe_listener_request) ->
        Json_serializers.describe_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.DescribeListener" ~service
      ~output_deserializer:Json_deserializers.describe_listener_response_of_yojson
      ~error_deserializer

  let request context (request : describe_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccelerators = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_accelerators_request) -> [])
      ~input_serializer:(fun (request : list_accelerators_request) ->
        Json_serializers.list_accelerators_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListAccelerators" ~service
      ~output_deserializer:Json_deserializers.list_accelerators_response_of_yojson
      ~error_deserializer

  let request context (request : list_accelerators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_accelerators_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_accelerators_request) (output : list_accelerators_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_accelerators_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_accelerators_response) =
    match output.accelerators with Some items -> items | None -> []
end

module ListByoipCidrs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_byoip_cidrs_request) -> [])
      ~input_serializer:(fun (request : list_byoip_cidrs_request) ->
        Json_serializers.list_byoip_cidrs_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListByoipCidrs" ~service
      ~output_deserializer:Json_deserializers.list_byoip_cidrs_response_of_yojson
      ~error_deserializer

  let request context (request : list_byoip_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_byoip_cidrs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_byoip_cidrs_request) (output : list_byoip_cidrs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_byoip_cidrs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_byoip_cidrs_response) =
    match output.byoip_cidrs with Some items -> items | None -> []
end

module ListCrossAccountAttachments = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cross_account_attachments_request) -> [])
      ~input_serializer:(fun (request : list_cross_account_attachments_request) ->
        Json_serializers.list_cross_account_attachments_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCrossAccountAttachments" ~service
      ~output_deserializer:Json_deserializers.list_cross_account_attachments_response_of_yojson
      ~error_deserializer

  let request context (request : list_cross_account_attachments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cross_account_attachments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cross_account_attachments_request)
          (output : list_cross_account_attachments_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cross_account_attachments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cross_account_attachments_response) =
    match output.cross_account_attachments with Some items -> items | None -> []
end

module ListCrossAccountResourceAccounts = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cross_account_resource_accounts_request) -> [])
      ~input_serializer:(fun (request : list_cross_account_resource_accounts_request) ->
        Json_serializers.list_cross_account_resource_accounts_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCrossAccountResourceAccounts" ~service
      ~output_deserializer:
        Json_deserializers.list_cross_account_resource_accounts_response_of_yojson
      ~error_deserializer

  let request context (request : list_cross_account_resource_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cross_account_resource_accounts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCrossAccountResources = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cross_account_resources_request) -> [])
      ~input_serializer:(fun (request : list_cross_account_resources_request) ->
        Json_serializers.list_cross_account_resources_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCrossAccountResources" ~service
      ~output_deserializer:Json_deserializers.list_cross_account_resources_response_of_yojson
      ~error_deserializer

  let request context (request : list_cross_account_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cross_account_resources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cross_account_resources_request)
          (output : list_cross_account_resources_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cross_account_resources_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cross_account_resources_response) =
    match output.cross_account_resources with Some items -> items | None -> []
end

module ListCustomRoutingAccelerators = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_routing_accelerators_request) -> [])
      ~input_serializer:(fun (request : list_custom_routing_accelerators_request) ->
        Json_serializers.list_custom_routing_accelerators_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCustomRoutingAccelerators" ~service
      ~output_deserializer:Json_deserializers.list_custom_routing_accelerators_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_routing_accelerators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_routing_accelerators_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_routing_accelerators_request)
          (output : list_custom_routing_accelerators_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_routing_accelerators_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_routing_accelerators_response) =
    match output.accelerators with Some items -> items | None -> []
end

module ListCustomRoutingEndpointGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_routing_endpoint_groups_request) -> [])
      ~input_serializer:(fun (request : list_custom_routing_endpoint_groups_request) ->
        Json_serializers.list_custom_routing_endpoint_groups_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCustomRoutingEndpointGroups" ~service
      ~output_deserializer:Json_deserializers.list_custom_routing_endpoint_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_routing_endpoint_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_routing_endpoint_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_routing_endpoint_groups_request)
          (output : list_custom_routing_endpoint_groups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_routing_endpoint_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_routing_endpoint_groups_response) =
    match output.endpoint_groups with Some items -> items | None -> []
end

module ListCustomRoutingListeners = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_routing_listeners_request) -> [])
      ~input_serializer:(fun (request : list_custom_routing_listeners_request) ->
        Json_serializers.list_custom_routing_listeners_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCustomRoutingListeners" ~service
      ~output_deserializer:Json_deserializers.list_custom_routing_listeners_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_routing_listeners_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_routing_listeners_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_routing_listeners_request)
          (output : list_custom_routing_listeners_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_routing_listeners_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_routing_listeners_response) =
    match output.listeners with Some items -> items | None -> []
end

module ListCustomRoutingPortMappings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_routing_port_mappings_request) -> [])
      ~input_serializer:(fun (request : list_custom_routing_port_mappings_request) ->
        Json_serializers.list_custom_routing_port_mappings_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCustomRoutingPortMappings" ~service
      ~output_deserializer:Json_deserializers.list_custom_routing_port_mappings_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_routing_port_mappings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_routing_port_mappings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_routing_port_mappings_request)
          (output : list_custom_routing_port_mappings_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_routing_port_mappings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_routing_port_mappings_response) =
    match output.port_mappings with Some items -> items | None -> []
end

module ListCustomRoutingPortMappingsByDestination = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EndpointNotFoundException of endpoint_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_routing_port_mappings_by_destination_request) -> [])
      ~input_serializer:(fun (request : list_custom_routing_port_mappings_by_destination_request) ->
        Json_serializers.list_custom_routing_port_mappings_by_destination_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListCustomRoutingPortMappingsByDestination" ~service
      ~output_deserializer:
        Json_deserializers.list_custom_routing_port_mappings_by_destination_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_routing_port_mappings_by_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_custom_routing_port_mappings_by_destination_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_routing_port_mappings_by_destination_request)
          (output : list_custom_routing_port_mappings_by_destination_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_routing_port_mappings_by_destination_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_routing_port_mappings_by_destination_response) =
    match output.destination_port_mappings with Some items -> items | None -> []
end

module ListEndpointGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_endpoint_groups_request) -> [])
      ~input_serializer:(fun (request : list_endpoint_groups_request) ->
        Json_serializers.list_endpoint_groups_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListEndpointGroups" ~service
      ~output_deserializer:Json_deserializers.list_endpoint_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_endpoint_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoint_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoint_groups_request) (output : list_endpoint_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoint_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoint_groups_response) =
    match output.endpoint_groups with Some items -> items | None -> []
end

module ListListeners = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_listeners_request) -> [])
      ~input_serializer:(fun (request : list_listeners_request) ->
        Json_serializers.list_listeners_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ListListeners" ~service
      ~output_deserializer:Json_deserializers.list_listeners_response_of_yojson ~error_deserializer

  let request context (request : list_listeners_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_listeners_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_listeners_request) (output : list_listeners_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_listeners_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_listeners_response) =
    match output.listeners with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AttachmentNotFoundException of attachment_not_found_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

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
      ~shape_name:"GlobalAccelerator_V20180706.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvisionByoipCidr = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `IncorrectCidrStateException of incorrect_cidr_state_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : provision_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : provision_byoip_cidr_request) ->
        Json_serializers.provision_byoip_cidr_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.ProvisionByoipCidr" ~service
      ~output_deserializer:Json_deserializers.provision_byoip_cidr_response_of_yojson
      ~error_deserializer

  let request context (request : provision_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveCustomRoutingEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `EndpointNotFoundException of endpoint_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_custom_routing_endpoints_request) -> [])
      ~input_serializer:(fun (request : remove_custom_routing_endpoints_request) ->
        Json_serializers.remove_custom_routing_endpoints_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.RemoveCustomRoutingEndpoints" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_custom_routing_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_custom_routing_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_endpoints_request) -> [])
      ~input_serializer:(fun (request : remove_endpoints_request) ->
        Json_serializers.remove_endpoints_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.RemoveEndpoints" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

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
      ~shape_name:"GlobalAccelerator_V20180706.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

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
      ~shape_name:"GlobalAccelerator_V20180706.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_accelerator_request) -> [])
      ~input_serializer:(fun (request : update_accelerator_request) ->
        Json_serializers.update_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateAccelerator" ~service
      ~output_deserializer:Json_deserializers.update_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : update_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAcceleratorAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_accelerator_attributes_request) -> [])
      ~input_serializer:(fun (request : update_accelerator_attributes_request) ->
        Json_serializers.update_accelerator_attributes_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateAcceleratorAttributes" ~service
      ~output_deserializer:Json_deserializers.update_accelerator_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : update_accelerator_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_accelerator_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCrossAccountAttachment = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AttachmentNotFoundException of attachment_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cross_account_attachment_request) -> [])
      ~input_serializer:(fun (request : update_cross_account_attachment_request) ->
        Json_serializers.update_cross_account_attachment_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateCrossAccountAttachment" ~service
      ~output_deserializer:Json_deserializers.update_cross_account_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : update_cross_account_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cross_account_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomRoutingAccelerator = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `ConflictException of conflict_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_custom_routing_accelerator_request) -> [])
      ~input_serializer:(fun (request : update_custom_routing_accelerator_request) ->
        Json_serializers.update_custom_routing_accelerator_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateCustomRoutingAccelerator" ~service
      ~output_deserializer:Json_deserializers.update_custom_routing_accelerator_response_of_yojson
      ~error_deserializer

  let request context (request : update_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_routing_accelerator_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomRoutingAcceleratorAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AcceleratorNotFoundException of accelerator_not_found_exception
    | `AccessDeniedException of access_denied_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `TransactionInProgressException of transaction_in_progress_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_custom_routing_accelerator_attributes_request) -> [])
      ~input_serializer:(fun (request : update_custom_routing_accelerator_attributes_request) ->
        Json_serializers.update_custom_routing_accelerator_attributes_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateCustomRoutingAcceleratorAttributes" ~service
      ~output_deserializer:
        Json_deserializers.update_custom_routing_accelerator_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : update_custom_routing_accelerator_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_routing_accelerator_attributes_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomRoutingListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_custom_routing_listener_request) -> [])
      ~input_serializer:(fun (request : update_custom_routing_listener_request) ->
        Json_serializers.update_custom_routing_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateCustomRoutingListener" ~service
      ~output_deserializer:Json_deserializers.update_custom_routing_listener_response_of_yojson
      ~error_deserializer

  let request context (request : update_custom_routing_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_routing_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpointGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointGroupNotFoundException of endpoint_group_not_found_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `LimitExceededException of limit_exceeded_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_endpoint_group_request) -> [])
      ~input_serializer:(fun (request : update_endpoint_group_request) ->
        Json_serializers.update_endpoint_group_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateEndpointGroup" ~service
      ~output_deserializer:Json_deserializers.update_endpoint_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_endpoint_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception
    | `InvalidPortRangeException of invalid_port_range_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_listener_request) -> [])
      ~input_serializer:(fun (request : update_listener_request) ->
        Json_serializers.update_listener_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.UpdateListener" ~service
      ~output_deserializer:Json_deserializers.update_listener_response_of_yojson ~error_deserializer

  let request context (request : update_listener_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_listener_request) =
    Smaws_Lib.Direct.call context operation request
end

module WithdrawByoipCidr = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ByoipCidrNotFoundException of byoip_cidr_not_found_exception
    | `IncorrectCidrStateException of incorrect_cidr_state_exception
    | `InternalServiceErrorException of internal_service_error_exception
    | `InvalidArgumentException of invalid_argument_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : withdraw_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : withdraw_byoip_cidr_request) ->
        Json_serializers.withdraw_byoip_cidr_request_to_yojson request)
      ~shape_name:"GlobalAccelerator_V20180706.WithdrawByoipCidr" ~service
      ~output_deserializer:Json_deserializers.withdraw_byoip_cidr_response_of_yojson
      ~error_deserializer

  let request context (request : withdraw_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : withdraw_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end
