open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AttachInstances = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_instances_query) -> [])
      ~input_serializer:(fun (request : attach_instances_query) ->
        attach_instances_query_to_query [] request)
      ~action:"AttachInstances" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : attach_instances_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_instances_query) =
    Smaws_Lib.Direct.call context operation request
end

module AttachLoadBalancers = struct
  let error_to_string = function
    | `InstanceRefreshInProgressFault _ ->
        "com.amazonaws.autoscaling#InstanceRefreshInProgressFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InstanceRefreshInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_refresh_in_progress_fault_of_xml
        with
        | Ok s -> `InstanceRefreshInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_load_balancers_type) -> [])
      ~input_serializer:(fun (request : attach_load_balancers_type) ->
        attach_load_balancers_type_to_query [] request)
      ~action:"AttachLoadBalancers" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:attach_load_balancers_result_type_of_xml ~error_deserializer

  let request context (request : attach_load_balancers_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_load_balancers_type) =
    Smaws_Lib.Direct.call context operation request
end

module AttachLoadBalancerTargetGroups = struct
  let error_to_string = function
    | `InstanceRefreshInProgressFault _ ->
        "com.amazonaws.autoscaling#InstanceRefreshInProgressFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InstanceRefreshInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_refresh_in_progress_fault_of_xml
        with
        | Ok s -> `InstanceRefreshInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_load_balancer_target_groups_type) -> [])
      ~input_serializer:(fun (request : attach_load_balancer_target_groups_type) ->
        attach_load_balancer_target_groups_type_to_query [] request)
      ~action:"AttachLoadBalancerTargetGroups"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:attach_load_balancer_target_groups_result_type_of_xml ~error_deserializer

  let request context (request : attach_load_balancer_target_groups_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_load_balancer_target_groups_type) =
    Smaws_Lib.Direct.call context operation request
end

module AttachTrafficSources = struct
  let error_to_string = function
    | `InstanceRefreshInProgressFault _ ->
        "com.amazonaws.autoscaling#InstanceRefreshInProgressFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InstanceRefreshInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_refresh_in_progress_fault_of_xml
        with
        | Ok s -> `InstanceRefreshInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_traffic_sources_type) -> [])
      ~input_serializer:(fun (request : attach_traffic_sources_type) ->
        attach_traffic_sources_type_to_query [] request)
      ~action:"AttachTrafficSources"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:attach_traffic_sources_result_type_of_xml ~error_deserializer

  let request context (request : attach_traffic_sources_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_traffic_sources_type) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteScheduledAction = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : batch_delete_scheduled_action_type) -> [])
      ~input_serializer:(fun (request : batch_delete_scheduled_action_type) ->
        batch_delete_scheduled_action_type_to_query [] request)
      ~action:"BatchDeleteScheduledAction"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:batch_delete_scheduled_action_answer_of_xml ~error_deserializer

  let request context (request : batch_delete_scheduled_action_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_scheduled_action_type) =
    Smaws_Lib.Direct.call context operation request
end

module BatchPutScheduledUpdateGroupAction = struct
  let error_to_string = function
    | `AlreadyExistsFault _ -> "com.amazonaws.autoscaling#AlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_fault_of_xml
        with
        | Ok s -> `AlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : batch_put_scheduled_update_group_action_type) -> [])
      ~input_serializer:(fun (request : batch_put_scheduled_update_group_action_type) ->
        batch_put_scheduled_update_group_action_type_to_query [] request)
      ~action:"BatchPutScheduledUpdateGroupAction"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:batch_put_scheduled_update_group_action_answer_of_xml ~error_deserializer

  let request context (request : batch_put_scheduled_update_group_action_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_put_scheduled_update_group_action_type) =
    Smaws_Lib.Direct.call context operation request
end

module CancelInstanceRefresh = struct
  let error_to_string = function
    | `ActiveInstanceRefreshNotFoundFault _ ->
        "com.amazonaws.autoscaling#ActiveInstanceRefreshNotFoundFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ActiveInstanceRefreshNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:active_instance_refresh_not_found_fault_of_xml
        with
        | Ok s -> `ActiveInstanceRefreshNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : cancel_instance_refresh_type) -> [])
      ~input_serializer:(fun (request : cancel_instance_refresh_type) ->
        cancel_instance_refresh_type_to_query [] request)
      ~action:"CancelInstanceRefresh"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:cancel_instance_refresh_answer_of_xml ~error_deserializer

  let request context (request : cancel_instance_refresh_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_instance_refresh_type) =
    Smaws_Lib.Direct.call context operation request
end

module CompleteLifecycleAction = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : complete_lifecycle_action_type) -> [])
      ~input_serializer:(fun (request : complete_lifecycle_action_type) ->
        complete_lifecycle_action_type_to_query [] request)
      ~action:"CompleteLifecycleAction"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:complete_lifecycle_action_answer_of_xml ~error_deserializer

  let request context (request : complete_lifecycle_action_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : complete_lifecycle_action_type) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutoScalingGroup = struct
  let error_to_string = function
    | `AlreadyExistsFault _ -> "com.amazonaws.autoscaling#AlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_fault_of_xml
        with
        | Ok s -> `AlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_auto_scaling_group_type) -> [])
      ~input_serializer:(fun (request : create_auto_scaling_group_type) ->
        create_auto_scaling_group_type_to_query [] request)
      ~action:"CreateAutoScalingGroup"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_auto_scaling_group_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_auto_scaling_group_type) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLaunchConfiguration = struct
  let error_to_string = function
    | `AlreadyExistsFault _ -> "com.amazonaws.autoscaling#AlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_fault_of_xml
        with
        | Ok s -> `AlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_launch_configuration_type) -> [])
      ~input_serializer:(fun (request : create_launch_configuration_type) ->
        create_launch_configuration_type_to_query [] request)
      ~action:"CreateLaunchConfiguration"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_launch_configuration_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_launch_configuration_type) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOrUpdateTags = struct
  let error_to_string = function
    | `AlreadyExistsFault _ -> "com.amazonaws.autoscaling#AlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_fault_of_xml
        with
        | Ok s -> `AlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_or_update_tags_type) -> [])
      ~input_serializer:(fun (request : create_or_update_tags_type) ->
        create_or_update_tags_type_to_query [] request)
      ~action:"CreateOrUpdateTags" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : create_or_update_tags_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_or_update_tags_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutoScalingGroup = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_auto_scaling_group_type) -> [])
      ~input_serializer:(fun (request : delete_auto_scaling_group_type) ->
        delete_auto_scaling_group_type_to_query [] request)
      ~action:"DeleteAutoScalingGroup"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_auto_scaling_group_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_auto_scaling_group_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLaunchConfiguration = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : launch_configuration_name_type) -> [])
      ~input_serializer:(fun (request : launch_configuration_name_type) ->
        launch_configuration_name_type_to_query [] request)
      ~action:"DeleteLaunchConfiguration"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : launch_configuration_name_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : launch_configuration_name_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLifecycleHook = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_lifecycle_hook_type) -> [])
      ~input_serializer:(fun (request : delete_lifecycle_hook_type) ->
        delete_lifecycle_hook_type_to_query [] request)
      ~action:"DeleteLifecycleHook" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:delete_lifecycle_hook_answer_of_xml ~error_deserializer

  let request context (request : delete_lifecycle_hook_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_lifecycle_hook_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotificationConfiguration = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_notification_configuration_type) -> [])
      ~input_serializer:(fun (request : delete_notification_configuration_type) ->
        delete_notification_configuration_type_to_query [] request)
      ~action:"DeleteNotificationConfiguration"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_notification_configuration_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notification_configuration_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_policy_type) -> [])
      ~input_serializer:(fun (request : delete_policy_type) ->
        delete_policy_type_to_query [] request)
      ~action:"DeletePolicy" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_policy_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledAction = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_scheduled_action_type) -> [])
      ~input_serializer:(fun (request : delete_scheduled_action_type) ->
        delete_scheduled_action_type_to_query [] request)
      ~action:"DeleteScheduledAction"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_scheduled_action_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_action_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_tags_type) -> [])
      ~input_serializer:(fun (request : delete_tags_type) -> delete_tags_type_to_query [] request)
      ~action:"DeleteTags" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_tags_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_type) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWarmPool = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_warm_pool_type) -> [])
      ~input_serializer:(fun (request : delete_warm_pool_type) ->
        delete_warm_pool_type_to_query [] request)
      ~action:"DeleteWarmPool" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:delete_warm_pool_answer_of_xml ~error_deserializer

  let request context (request : delete_warm_pool_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_warm_pool_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountLimits = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeAccountLimits"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_account_limits_answer_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAdjustmentTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeAdjustmentTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_adjustment_types_answer_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoScalingGroups = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : auto_scaling_group_names_type) -> [])
      ~input_serializer:(fun (request : auto_scaling_group_names_type) ->
        auto_scaling_group_names_type_to_query [] request)
      ~action:"DescribeAutoScalingGroups"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:auto_scaling_groups_type_of_xml ~error_deserializer

  let request context (request : auto_scaling_group_names_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : auto_scaling_group_names_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoScalingInstances = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_auto_scaling_instances_type) -> [])
      ~input_serializer:(fun (request : describe_auto_scaling_instances_type) ->
        describe_auto_scaling_instances_type_to_query [] request)
      ~action:"DescribeAutoScalingInstances"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:auto_scaling_instances_type_of_xml ~error_deserializer

  let request context (request : describe_auto_scaling_instances_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_auto_scaling_instances_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoScalingNotificationTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeAutoScalingNotificationTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_auto_scaling_notification_types_answer_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceRefreshes = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_instance_refreshes_type) -> [])
      ~input_serializer:(fun (request : describe_instance_refreshes_type) ->
        describe_instance_refreshes_type_to_query [] request)
      ~action:"DescribeInstanceRefreshes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_instance_refreshes_answer_of_xml ~error_deserializer

  let request context (request : describe_instance_refreshes_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_refreshes_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLaunchConfigurations = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : launch_configuration_names_type) -> [])
      ~input_serializer:(fun (request : launch_configuration_names_type) ->
        launch_configuration_names_type_to_query [] request)
      ~action:"DescribeLaunchConfigurations"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:launch_configurations_type_of_xml ~error_deserializer

  let request context (request : launch_configuration_names_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : launch_configuration_names_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLifecycleHookTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeLifecycleHookTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_lifecycle_hook_types_answer_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLifecycleHooks = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_lifecycle_hooks_type) -> [])
      ~input_serializer:(fun (request : describe_lifecycle_hooks_type) ->
        describe_lifecycle_hooks_type_to_query [] request)
      ~action:"DescribeLifecycleHooks"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_lifecycle_hooks_answer_of_xml ~error_deserializer

  let request context (request : describe_lifecycle_hooks_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_lifecycle_hooks_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLoadBalancerTargetGroups = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_load_balancer_target_groups_request) -> [])
      ~input_serializer:(fun (request : describe_load_balancer_target_groups_request) ->
        describe_load_balancer_target_groups_request_to_query [] request)
      ~action:"DescribeLoadBalancerTargetGroups"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_load_balancer_target_groups_response_of_xml ~error_deserializer

  let request context (request : describe_load_balancer_target_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_load_balancer_target_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLoadBalancers = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_load_balancers_request) -> [])
      ~input_serializer:(fun (request : describe_load_balancers_request) ->
        describe_load_balancers_request_to_query [] request)
      ~action:"DescribeLoadBalancers"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_load_balancers_response_of_xml ~error_deserializer

  let request context (request : describe_load_balancers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_load_balancers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMetricCollectionTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeMetricCollectionTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_metric_collection_types_answer_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNotificationConfigurations = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_notification_configurations_type) -> [])
      ~input_serializer:(fun (request : describe_notification_configurations_type) ->
        describe_notification_configurations_type_to_query [] request)
      ~action:"DescribeNotificationConfigurations"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_notification_configurations_answer_of_xml ~error_deserializer

  let request context (request : describe_notification_configurations_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notification_configurations_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePolicies = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_policies_type) -> [])
      ~input_serializer:(fun (request : describe_policies_type) ->
        describe_policies_type_to_query [] request)
      ~action:"DescribePolicies" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:policies_type_of_xml ~error_deserializer

  let request context (request : describe_policies_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_policies_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalingActivities = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_scaling_activities_type) -> [])
      ~input_serializer:(fun (request : describe_scaling_activities_type) ->
        describe_scaling_activities_type_to_query [] request)
      ~action:"DescribeScalingActivities"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:activities_type_of_xml ~error_deserializer

  let request context (request : describe_scaling_activities_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_activities_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalingProcessTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeScalingProcessTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:processes_type_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScheduledActions = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_scheduled_actions_type) -> [])
      ~input_serializer:(fun (request : describe_scheduled_actions_type) ->
        describe_scheduled_actions_type_to_query [] request)
      ~action:"DescribeScheduledActions"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:scheduled_actions_type_of_xml ~error_deserializer

  let request context (request : describe_scheduled_actions_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scheduled_actions_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTags = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_tags_type) -> [])
      ~input_serializer:(fun (request : describe_tags_type) ->
        describe_tags_type_to_query [] request)
      ~action:"DescribeTags" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:tags_type_of_xml ~error_deserializer

  let request context (request : describe_tags_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_type) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTerminationPolicyTypes = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeTerminationPolicyTypes"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_termination_policy_types_answer_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrafficSources = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_traffic_sources_request) -> [])
      ~input_serializer:(fun (request : describe_traffic_sources_request) ->
        describe_traffic_sources_request_to_query [] request)
      ~action:"DescribeTrafficSources"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:describe_traffic_sources_response_of_xml ~error_deserializer

  let request context (request : describe_traffic_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_traffic_sources_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWarmPool = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.autoscaling#InvalidNextToken"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_warm_pool_type) -> [])
      ~input_serializer:(fun (request : describe_warm_pool_type) ->
        describe_warm_pool_type_to_query [] request)
      ~action:"DescribeWarmPool" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:describe_warm_pool_answer_of_xml ~error_deserializer

  let request context (request : describe_warm_pool_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_warm_pool_type) =
    Smaws_Lib.Direct.call context operation request
end

module DetachInstances = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_instances_query) -> [])
      ~input_serializer:(fun (request : detach_instances_query) ->
        detach_instances_query_to_query [] request)
      ~action:"DetachInstances" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:detach_instances_answer_of_xml ~error_deserializer

  let request context (request : detach_instances_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_instances_query) =
    Smaws_Lib.Direct.call context operation request
end

module DetachLoadBalancerTargetGroups = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_load_balancer_target_groups_type) -> [])
      ~input_serializer:(fun (request : detach_load_balancer_target_groups_type) ->
        detach_load_balancer_target_groups_type_to_query [] request)
      ~action:"DetachLoadBalancerTargetGroups"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:detach_load_balancer_target_groups_result_type_of_xml ~error_deserializer

  let request context (request : detach_load_balancer_target_groups_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_load_balancer_target_groups_type) =
    Smaws_Lib.Direct.call context operation request
end

module DetachLoadBalancers = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_load_balancers_type) -> [])
      ~input_serializer:(fun (request : detach_load_balancers_type) ->
        detach_load_balancers_type_to_query [] request)
      ~action:"DetachLoadBalancers" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:detach_load_balancers_result_type_of_xml ~error_deserializer

  let request context (request : detach_load_balancers_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_load_balancers_type) =
    Smaws_Lib.Direct.call context operation request
end

module DetachTrafficSources = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_traffic_sources_type) -> [])
      ~input_serializer:(fun (request : detach_traffic_sources_type) ->
        detach_traffic_sources_type_to_query [] request)
      ~action:"DetachTrafficSources"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:detach_traffic_sources_result_type_of_xml ~error_deserializer

  let request context (request : detach_traffic_sources_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_traffic_sources_type) =
    Smaws_Lib.Direct.call context operation request
end

module DisableMetricsCollection = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disable_metrics_collection_query) -> [])
      ~input_serializer:(fun (request : disable_metrics_collection_query) ->
        disable_metrics_collection_query_to_query [] request)
      ~action:"DisableMetricsCollection"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : disable_metrics_collection_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_metrics_collection_query) =
    Smaws_Lib.Direct.call context operation request
end

module EnableMetricsCollection = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_metrics_collection_query) -> [])
      ~input_serializer:(fun (request : enable_metrics_collection_query) ->
        enable_metrics_collection_query_to_query [] request)
      ~action:"EnableMetricsCollection"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : enable_metrics_collection_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_metrics_collection_query) =
    Smaws_Lib.Direct.call context operation request
end

module EnterStandby = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enter_standby_query) -> [])
      ~input_serializer:(fun (request : enter_standby_query) ->
        enter_standby_query_to_query [] request)
      ~action:"EnterStandby" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:enter_standby_answer_of_xml ~error_deserializer

  let request context (request : enter_standby_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enter_standby_query) =
    Smaws_Lib.Direct.call context operation request
end

module ExecutePolicy = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : execute_policy_type) -> [])
      ~input_serializer:(fun (request : execute_policy_type) ->
        execute_policy_type_to_query [] request)
      ~action:"ExecutePolicy" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : execute_policy_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_policy_type) =
    Smaws_Lib.Direct.call context operation request
end

module ExitStandby = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : exit_standby_query) -> [])
      ~input_serializer:(fun (request : exit_standby_query) ->
        exit_standby_query_to_query [] request)
      ~action:"ExitStandby" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:exit_standby_answer_of_xml ~error_deserializer

  let request context (request : exit_standby_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : exit_standby_query) =
    Smaws_Lib.Direct.call context operation request
end

module GetPredictiveScalingForecast = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_predictive_scaling_forecast_type) -> [])
      ~input_serializer:(fun (request : get_predictive_scaling_forecast_type) ->
        get_predictive_scaling_forecast_type_to_query [] request)
      ~action:"GetPredictiveScalingForecast"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:get_predictive_scaling_forecast_answer_of_xml ~error_deserializer

  let request context (request : get_predictive_scaling_forecast_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_predictive_scaling_forecast_type) =
    Smaws_Lib.Direct.call context operation request
end

module LaunchInstances = struct
  let error_to_string = function
    | `IdempotentParameterMismatchError _ ->
        "com.amazonaws.autoscaling#IdempotentParameterMismatchError"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "IdempotentParameterMismatch" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:idempotent_parameter_mismatch_error_of_xml
        with
        | Ok s -> `IdempotentParameterMismatchError s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : launch_instances_request) -> [])
      ~input_serializer:(fun (request : launch_instances_request) ->
        launch_instances_request_to_query [] request)
      ~action:"LaunchInstances" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:launch_instances_result_of_xml ~error_deserializer

  let request context (request : launch_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : launch_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLifecycleHook = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_lifecycle_hook_type) -> [])
      ~input_serializer:(fun (request : put_lifecycle_hook_type) ->
        put_lifecycle_hook_type_to_query [] request)
      ~action:"PutLifecycleHook" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:put_lifecycle_hook_answer_of_xml ~error_deserializer

  let request context (request : put_lifecycle_hook_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_lifecycle_hook_type) =
    Smaws_Lib.Direct.call context operation request
end

module PutNotificationConfiguration = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_notification_configuration_type) -> [])
      ~input_serializer:(fun (request : put_notification_configuration_type) ->
        put_notification_configuration_type_to_query [] request)
      ~action:"PutNotificationConfiguration"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_notification_configuration_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_notification_configuration_type) =
    Smaws_Lib.Direct.call context operation request
end

module PutScalingPolicy = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_scaling_policy_type) -> [])
      ~input_serializer:(fun (request : put_scaling_policy_type) ->
        put_scaling_policy_type_to_query [] request)
      ~action:"PutScalingPolicy" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:policy_arn_type_of_xml ~error_deserializer

  let request context (request : put_scaling_policy_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_scaling_policy_type) =
    Smaws_Lib.Direct.call context operation request
end

module PutScheduledUpdateGroupAction = struct
  let error_to_string = function
    | `AlreadyExistsFault _ -> "com.amazonaws.autoscaling#AlreadyExistsFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_fault_of_xml
        with
        | Ok s -> `AlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_scheduled_update_group_action_type) -> [])
      ~input_serializer:(fun (request : put_scheduled_update_group_action_type) ->
        put_scheduled_update_group_action_type_to_query [] request)
      ~action:"PutScheduledUpdateGroupAction"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_scheduled_update_group_action_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_scheduled_update_group_action_type) =
    Smaws_Lib.Direct.call context operation request
end

module PutWarmPool = struct
  let error_to_string = function
    | `InstanceRefreshInProgressFault _ ->
        "com.amazonaws.autoscaling#InstanceRefreshInProgressFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InstanceRefreshInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_refresh_in_progress_fault_of_xml
        with
        | Ok s -> `InstanceRefreshInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_warm_pool_type) -> [])
      ~input_serializer:(fun (request : put_warm_pool_type) ->
        put_warm_pool_type_to_query [] request)
      ~action:"PutWarmPool" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:put_warm_pool_answer_of_xml ~error_deserializer

  let request context (request : put_warm_pool_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_warm_pool_type) =
    Smaws_Lib.Direct.call context operation request
end

module RecordLifecycleActionHeartbeat = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : record_lifecycle_action_heartbeat_type) -> [])
      ~input_serializer:(fun (request : record_lifecycle_action_heartbeat_type) ->
        record_lifecycle_action_heartbeat_type_to_query [] request)
      ~action:"RecordLifecycleActionHeartbeat"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:record_lifecycle_action_heartbeat_answer_of_xml ~error_deserializer

  let request context (request : record_lifecycle_action_heartbeat_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : record_lifecycle_action_heartbeat_type) =
    Smaws_Lib.Direct.call context operation request
end

module ResumeProcesses = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : scaling_process_query) -> [])
      ~input_serializer:(fun (request : scaling_process_query) ->
        scaling_process_query_to_query [] request)
      ~action:"ResumeProcesses" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : scaling_process_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : scaling_process_query) =
    Smaws_Lib.Direct.call context operation request
end

module RollbackInstanceRefresh = struct
  let error_to_string = function
    | `ActiveInstanceRefreshNotFoundFault _ ->
        "com.amazonaws.autoscaling#ActiveInstanceRefreshNotFoundFault"
    | `IrreversibleInstanceRefreshFault _ ->
        "com.amazonaws.autoscaling#IrreversibleInstanceRefreshFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ActiveInstanceRefreshNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:active_instance_refresh_not_found_fault_of_xml
        with
        | Ok s -> `ActiveInstanceRefreshNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IrreversibleInstanceRefresh" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:irreversible_instance_refresh_fault_of_xml
        with
        | Ok s -> `IrreversibleInstanceRefreshFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : rollback_instance_refresh_type) -> [])
      ~input_serializer:(fun (request : rollback_instance_refresh_type) ->
        rollback_instance_refresh_type_to_query [] request)
      ~action:"RollbackInstanceRefresh"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:rollback_instance_refresh_answer_of_xml ~error_deserializer

  let request context (request : rollback_instance_refresh_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rollback_instance_refresh_type) =
    Smaws_Lib.Direct.call context operation request
end

module SetDesiredCapacity = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_desired_capacity_type) -> [])
      ~input_serializer:(fun (request : set_desired_capacity_type) ->
        set_desired_capacity_type_to_query [] request)
      ~action:"SetDesiredCapacity" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_desired_capacity_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_desired_capacity_type) =
    Smaws_Lib.Direct.call context operation request
end

module SetInstanceHealth = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_instance_health_query) -> [])
      ~input_serializer:(fun (request : set_instance_health_query) ->
        set_instance_health_query_to_query [] request)
      ~action:"SetInstanceHealth" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_instance_health_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_instance_health_query) =
    Smaws_Lib.Direct.call context operation request
end

module SetInstanceProtection = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_instance_protection_query) -> [])
      ~input_serializer:(fun (request : set_instance_protection_query) ->
        set_instance_protection_query_to_query [] request)
      ~action:"SetInstanceProtection"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:set_instance_protection_answer_of_xml ~error_deserializer

  let request context (request : set_instance_protection_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_instance_protection_query) =
    Smaws_Lib.Direct.call context operation request
end

module StartInstanceRefresh = struct
  let error_to_string = function
    | `InstanceRefreshInProgressFault _ ->
        "com.amazonaws.autoscaling#InstanceRefreshInProgressFault"
    | `LimitExceededFault _ -> "com.amazonaws.autoscaling#LimitExceededFault"
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InstanceRefreshInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_refresh_in_progress_fault_of_xml
        with
        | Ok s -> `InstanceRefreshInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_instance_refresh_type) -> [])
      ~input_serializer:(fun (request : start_instance_refresh_type) ->
        start_instance_refresh_type_to_query [] request)
      ~action:"StartInstanceRefresh"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:start_instance_refresh_answer_of_xml ~error_deserializer

  let request context (request : start_instance_refresh_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_instance_refresh_type) =
    Smaws_Lib.Direct.call context operation request
end

module SuspendProcesses = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ResourceInUseFault _ -> "com.amazonaws.autoscaling#ResourceInUseFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_fault_of_xml
        with
        | Ok s -> `ResourceInUseFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : scaling_process_query) -> [])
      ~input_serializer:(fun (request : scaling_process_query) ->
        scaling_process_query_to_query [] request)
      ~action:"SuspendProcesses" ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : scaling_process_query) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : scaling_process_query) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateInstanceInAutoScalingGroup = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : terminate_instance_in_auto_scaling_group_type) -> [])
      ~input_serializer:(fun (request : terminate_instance_in_auto_scaling_group_type) ->
        terminate_instance_in_auto_scaling_group_type_to_query [] request)
      ~action:"TerminateInstanceInAutoScalingGroup"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:activity_type_of_xml ~error_deserializer

  let request context (request : terminate_instance_in_auto_scaling_group_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_instance_in_auto_scaling_group_type) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutoScalingGroup = struct
  let error_to_string = function
    | `ResourceContentionFault _ -> "com.amazonaws.autoscaling#ResourceContentionFault"
    | `ScalingActivityInProgressFault _ ->
        "com.amazonaws.autoscaling#ScalingActivityInProgressFault"
    | `ServiceLinkedRoleFailure _ -> "com.amazonaws.autoscaling#ServiceLinkedRoleFailure"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceContention" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_contention_fault_of_xml
        with
        | Ok s -> `ResourceContentionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ScalingActivityInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:scaling_activity_in_progress_fault_of_xml
        with
        | Ok s -> `ScalingActivityInProgressFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_failure_of_xml
        with
        | Ok s -> `ServiceLinkedRoleFailure s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_auto_scaling_group_type) -> [])
      ~input_serializer:(fun (request : update_auto_scaling_group_type) ->
        update_auto_scaling_group_type_to_query [] request)
      ~action:"UpdateAutoScalingGroup"
      ~xmlNamespace:"http://autoscaling.amazonaws.com/doc/2011-01-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_auto_scaling_group_type) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_auto_scaling_group_type) =
    Smaws_Lib.Direct.call context operation request
end
