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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : auto_scaling_group_names_type) (output : auto_scaling_groups_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : auto_scaling_group_names_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : auto_scaling_groups_type) =
    match Some output.auto_scaling_groups with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_auto_scaling_instances_type)
          (output : auto_scaling_instances_type)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_auto_scaling_instances_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : auto_scaling_instances_type) =
    match output.auto_scaling_instances with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_instance_refreshes_type)
          (output : describe_instance_refreshes_answer)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_instance_refreshes_type) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : launch_configuration_names_type) (output : launch_configurations_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : launch_configuration_names_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : launch_configurations_type) =
    match Some output.launch_configurations with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_load_balancer_target_groups_request)
          (output : describe_load_balancer_target_groups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_load_balancer_target_groups_request) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_load_balancers_request)
          (output : describe_load_balancers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_load_balancers_request) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_notification_configurations_type)
          (output : describe_notification_configurations_answer)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_notification_configurations_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_notification_configurations_answer) =
    match Some output.notification_configurations with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_policies_type) (output : policies_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_policies_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : policies_type) =
    match output.scaling_policies with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scaling_activities_type) (output : activities_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scaling_activities_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : activities_type) =
    match Some output.activities with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scheduled_actions_type) (output : scheduled_actions_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scheduled_actions_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : scheduled_actions_type) =
    match output.scheduled_update_group_actions with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tags_type) (output : tags_type) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_tags_type) = Smaws_Lib.Direct.pages context paginator input
  let items (output : tags_type) = match output.tags with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_traffic_sources_request)
          (output : describe_traffic_sources_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_traffic_sources_request) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_warm_pool_type) (output : describe_warm_pool_answer) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_warm_pool_type) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_warm_pool_answer) =
    match output.instances with Some items -> items | None -> []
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

module Waiters = struct
  let rec jmespath_of_auto_scaling_groups_type (x : auto_scaling_groups_type) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ("AutoScalingGroups", jmespath_of_auto_scaling_groups x.auto_scaling_groups);
      ]

  and jmespath_of_auto_scaling_groups (x : auto_scaling_groups) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_auto_scaling_group v) x)

  and jmespath_of_auto_scaling_group (x : auto_scaling_group) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InstanceLifecyclePolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_lifecycle_policy v)
            x.instance_lifecycle_policy );
        ( "CapacityReservationSpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_reservation_specification v)
            x.capacity_reservation_specification );
        ( "AvailabilityZoneImpairmentPolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone_impairment_policy v)
            x.availability_zone_impairment_policy );
        ( "AvailabilityZoneDistribution",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone_distribution v)
            x.availability_zone_distribution );
        ( "DeletionProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deletion_protection v)
            x.deletion_protection );
        ( "InstanceMaintenancePolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_maintenance_policy v)
            x.instance_maintenance_policy );
        ( "TrafficSources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_traffic_sources v)
            x.traffic_sources );
        ( "DefaultInstanceWarmup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.default_instance_warmup );
        ( "DesiredCapacityType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.desired_capacity_type );
        ( "Context",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.context );
        ( "WarmPoolSize",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.warm_pool_size );
        ( "WarmPoolConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_warm_pool_configuration v)
            x.warm_pool_configuration );
        ( "CapacityRebalance",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.capacity_rebalance );
        ( "MaxInstanceLifetime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_instance_lifetime );
        ( "ServiceLinkedRoleARN",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.service_linked_role_ar_n );
        ( "NewInstancesProtectedFromScaleIn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.new_instances_protected_from_scale_in );
        ( "TerminationPolicies",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_termination_policies v)
            x.termination_policies );
        ( "Tags",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_description_list v) x.tags );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "EnabledMetrics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_enabled_metrics v)
            x.enabled_metrics );
        ( "VPCZoneIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vpc_zone_identifier );
        ( "PlacementGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.placement_group );
        ( "SuspendedProcesses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_suspended_processes v)
            x.suspended_processes );
        ("CreatedTime", Smaws_Lib.Waiter.Convert.of_timestamp x.created_time);
        ( "Instances",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_instances v) x.instances );
        ( "HealthCheckGracePeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.health_check_grace_period );
        ("HealthCheckType", Smaws_Lib.Jmespath.String x.health_check_type);
        ( "TargetGroupARNs",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_group_ar_ns v)
            x.target_group_ar_ns );
        ( "LoadBalancerNames",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_names v)
            x.load_balancer_names );
        ( "AvailabilityZoneIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone_ids v)
            x.availability_zone_ids );
        ("AvailabilityZones", jmespath_of_availability_zones x.availability_zones);
        ("DefaultCooldown", Smaws_Lib.Waiter.Convert.of_int x.default_cooldown);
        ( "PredictedCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.predicted_capacity );
        ("DesiredCapacity", Smaws_Lib.Waiter.Convert.of_int x.desired_capacity);
        ("MaxSize", Smaws_Lib.Waiter.Convert.of_int x.max_size);
        ("MinSize", Smaws_Lib.Waiter.Convert.of_int x.min_size);
        ( "MixedInstancesPolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_mixed_instances_policy v)
            x.mixed_instances_policy );
        ( "LaunchTemplate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_launch_template_specification v)
            x.launch_template );
        ( "LaunchConfigurationName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.launch_configuration_name );
        ( "AutoScalingGroupARN",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.auto_scaling_group_ar_n );
        ("AutoScalingGroupName", Smaws_Lib.Jmespath.String x.auto_scaling_group_name);
      ]

  and jmespath_of_instance_lifecycle_policy (x : instance_lifecycle_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RetentionTriggers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_retention_triggers v)
            x.retention_triggers );
      ]

  and jmespath_of_retention_triggers (x : retention_triggers) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TerminateHookAbandon",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_retention_action v)
            x.terminate_hook_abandon );
      ]

  and jmespath_of_retention_action (x : retention_action) =
    Smaws_Lib.Jmespath.String
      (match x with Terminate -> "terminate" | Retain -> "retain" | Unknown_value v -> v)

  and jmespath_of_capacity_reservation_specification (x : capacity_reservation_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CapacityReservationTarget",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_reservation_target v)
            x.capacity_reservation_target );
        ( "CapacityReservationPreference",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_reservation_preference v)
            x.capacity_reservation_preference );
      ]

  and jmespath_of_capacity_reservation_target (x : capacity_reservation_target) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CapacityReservationResourceGroupArns",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_reservation_resource_group_arns v)
            x.capacity_reservation_resource_group_arns );
        ( "CapacityReservationIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_reservation_ids v)
            x.capacity_reservation_ids );
      ]

  and jmespath_of_capacity_reservation_resource_group_arns
      (x : capacity_reservation_resource_group_arns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_capacity_reservation_ids (x : capacity_reservation_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_capacity_reservation_preference (x : capacity_reservation_preference) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Default -> "default"
      | None_ -> "none"
      | CapacityReservationsFirst -> "capacity-reservations-first"
      | CapacityReservationsOnly -> "capacity-reservations-only"
      | Unknown_value v -> v)

  and jmespath_of_availability_zone_impairment_policy (x : availability_zone_impairment_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ImpairedZoneHealthCheckBehavior",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_impaired_zone_health_check_behavior v)
            x.impaired_zone_health_check_behavior );
        ( "ZonalShiftEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.zonal_shift_enabled );
      ]

  and jmespath_of_impaired_zone_health_check_behavior (x : impaired_zone_health_check_behavior) =
    Smaws_Lib.Jmespath.String
      (match x with
      | IgnoreUnhealthy -> "IgnoreUnhealthy"
      | ReplaceUnhealthy -> "ReplaceUnhealthy"
      | Unknown_value v -> v)

  and jmespath_of_availability_zone_distribution (x : availability_zone_distribution) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CapacityDistributionStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_distribution_strategy v)
            x.capacity_distribution_strategy );
      ]

  and jmespath_of_capacity_distribution_strategy (x : capacity_distribution_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | RESERVATIONS_THEN_BALANCED -> "reservations-then-balanced"
      | BALANCED_BEST_EFFORT -> "balanced-best-effort"
      | BALANCED_ONLY -> "balanced-only"
      | Unknown_value v -> v)

  and jmespath_of_deletion_protection (x : deletion_protection) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PreventAllDeletion -> "prevent-all-deletion"
      | PreventForceDeletion -> "prevent-force-deletion"
      | None_ -> "none"
      | Unknown_value v -> v)

  and jmespath_of_instance_maintenance_policy (x : instance_maintenance_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MaxHealthyPercentage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_healthy_percentage );
        ( "MinHealthyPercentage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.min_healthy_percentage );
      ]

  and jmespath_of_traffic_sources (x : traffic_sources) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_traffic_source_identifier v) x)

  and jmespath_of_traffic_source_identifier (x : traffic_source_identifier) =
    Smaws_Lib.Jmespath.Object
      [
        ("Type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("Identifier", Smaws_Lib.Jmespath.String x.identifier);
      ]

  and jmespath_of_warm_pool_configuration (x : warm_pool_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InstanceReusePolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_reuse_policy v)
            x.instance_reuse_policy );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_warm_pool_status v) x.status );
        ( "PoolState",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_warm_pool_state v) x.pool_state
        );
        ( "MinSize",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.min_size
        );
        ( "MaxGroupPreparedCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_group_prepared_capacity );
      ]

  and jmespath_of_instance_reuse_policy (x : instance_reuse_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReuseOnScaleIn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.reuse_on_scale_in );
      ]

  and jmespath_of_warm_pool_status (x : warm_pool_status) =
    Smaws_Lib.Jmespath.String
      (match x with PendingDelete -> "PendingDelete" | Unknown_value v -> v)

  and jmespath_of_warm_pool_state (x : warm_pool_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Hibernated -> "Hibernated"
      | Running -> "Running"
      | Stopped -> "Stopped"
      | Unknown_value v -> v)

  and jmespath_of_termination_policies (x : termination_policies) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_tag_description_list (x : tag_description_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag_description v) x)

  and jmespath_of_tag_description (x : tag_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PropagateAtLaunch",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.propagate_at_launch );
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
        ( "ResourceType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_type
        );
        ( "ResourceId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_id );
      ]

  and jmespath_of_enabled_metrics (x : enabled_metrics) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_enabled_metric v) x)

  and jmespath_of_enabled_metric (x : enabled_metric) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Granularity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.granularity );
        ( "Metric",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.metric );
      ]

  and jmespath_of_suspended_processes (x : suspended_processes) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_suspended_process v) x)

  and jmespath_of_suspended_process (x : suspended_process) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SuspensionReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.suspension_reason );
        ( "ProcessName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.process_name
        );
      ]

  and jmespath_of_instances (x : instances) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_instance v) x)

  and jmespath_of_instance (x : instance) =
    Smaws_Lib.Jmespath.Object
      [
        ( "WeightedCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.weighted_capacity );
        ("ProtectedFromScaleIn", Smaws_Lib.Jmespath.Bool x.protected_from_scale_in);
        ( "ImageId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_id );
        ( "LaunchTemplate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_launch_template_specification v)
            x.launch_template );
        ( "LaunchConfigurationName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.launch_configuration_name );
        ("HealthStatus", Smaws_Lib.Jmespath.String x.health_status);
        ("LifecycleState", jmespath_of_lifecycle_state x.lifecycle_state);
        ( "AvailabilityZoneId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone_id );
        ("AvailabilityZone", Smaws_Lib.Jmespath.String x.availability_zone);
        ( "InstanceType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.instance_type
        );
        ("InstanceId", Smaws_Lib.Jmespath.String x.instance_id);
      ]

  and jmespath_of_launch_template_specification (x : launch_template_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ( "LaunchTemplateName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.launch_template_name );
        ( "LaunchTemplateId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.launch_template_id );
      ]

  and jmespath_of_lifecycle_state (x : lifecycle_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | WARMED_HIBERNATED -> "Warmed:Hibernated"
      | WARMED_RUNNING -> "Warmed:Running"
      | WARMED_STOPPED -> "Warmed:Stopped"
      | WARMED_TERMINATED -> "Warmed:Terminated"
      | WARMED_TERMINATING_RETAINED -> "Warmed:Terminating:Retained"
      | WARMED_TERMINATING_PROCEED -> "Warmed:Terminating:Proceed"
      | WARMED_TERMINATING_WAIT -> "Warmed:Terminating:Wait"
      | WARMED_TERMINATING -> "Warmed:Terminating"
      | WARMED_PENDING_RETAINED -> "Warmed:Pending:Retained"
      | WARMED_PENDING_PROCEED -> "Warmed:Pending:Proceed"
      | WARMED_PENDING_WAIT -> "Warmed:Pending:Wait"
      | WARMED_PENDING -> "Warmed:Pending"
      | ROOT_VOLUME_REPLACED -> "RootVolumeReplaced"
      | REPLACING_ROOT_VOLUME_PROCEED -> "ReplacingRootVolume:Proceed"
      | REPLACING_ROOT_VOLUME_WAIT -> "ReplacingRootVolume:Wait"
      | REPLACING_ROOT_VOLUME -> "ReplacingRootVolume"
      | STANDBY -> "Standby"
      | ENTERING_STANDBY -> "EnteringStandby"
      | DETACHED -> "Detached"
      | DETACHING -> "Detaching"
      | TERMINATED -> "Terminated"
      | TERMINATING_RETAINED -> "Terminating:Retained"
      | TERMINATING_PROCEED -> "Terminating:Proceed"
      | TERMINATING_WAIT -> "Terminating:Wait"
      | TERMINATING -> "Terminating"
      | IN_SERVICE -> "InService"
      | QUARANTINED -> "Quarantined"
      | PENDING_PROCEED -> "Pending:Proceed"
      | PENDING_WAIT -> "Pending:Wait"
      | PENDING -> "Pending"
      | Unknown_value v -> v)

  and jmespath_of_target_group_ar_ns (x : target_group_ar_ns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_load_balancer_names (x : load_balancer_names) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_availability_zone_ids (x : availability_zone_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_availability_zones (x : availability_zones) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_mixed_instances_policy (x : mixed_instances_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InstancesDistribution",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instances_distribution v)
            x.instances_distribution );
        ( "LaunchTemplate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_launch_template v)
            x.launch_template );
      ]

  and jmespath_of_instances_distribution (x : instances_distribution) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SpotMaxPrice",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.spot_max_price
        );
        ( "SpotInstancePools",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.spot_instance_pools );
        ( "SpotAllocationStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.spot_allocation_strategy );
        ( "OnDemandPercentageAboveBaseCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.on_demand_percentage_above_base_capacity );
        ( "OnDemandBaseCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.on_demand_base_capacity );
        ( "OnDemandAllocationStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.on_demand_allocation_strategy );
      ]

  and jmespath_of_launch_template (x : launch_template) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Overrides",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_overrides v) x.overrides );
        ( "LaunchTemplateSpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_launch_template_specification v)
            x.launch_template_specification );
      ]

  and jmespath_of_overrides (x : overrides) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_launch_template_overrides v) x)

  and jmespath_of_launch_template_overrides (x : launch_template_overrides) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ImageId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_id );
        ( "InstanceRequirements",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_requirements v)
            x.instance_requirements );
        ( "LaunchTemplateSpecification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_launch_template_specification v)
            x.launch_template_specification );
        ( "WeightedCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.weighted_capacity );
        ( "InstanceType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.instance_type
        );
      ]

  and jmespath_of_instance_requirements (x : instance_requirements) =
    Smaws_Lib.Jmespath.Object
      [
        ( "BaselinePerformanceFactors",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_baseline_performance_factors_request v)
            x.baseline_performance_factors );
        ( "AllowedInstanceTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_allowed_instance_types v)
            x.allowed_instance_types );
        ( "NetworkBandwidthGbps",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_bandwidth_gbps_request v)
            x.network_bandwidth_gbps );
        ( "AcceleratorTotalMemoryMiB",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_accelerator_total_memory_mi_b_request v)
            x.accelerator_total_memory_mi_b );
        ( "AcceleratorNames",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_accelerator_names v)
            x.accelerator_names );
        ( "AcceleratorManufacturers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_accelerator_manufacturers v)
            x.accelerator_manufacturers );
        ( "AcceleratorCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_accelerator_count_request v)
            x.accelerator_count );
        ( "AcceleratorTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_accelerator_types v)
            x.accelerator_types );
        ( "BaselineEbsBandwidthMbps",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_baseline_ebs_bandwidth_mbps_request v)
            x.baseline_ebs_bandwidth_mbps );
        ( "TotalLocalStorageGB",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_total_local_storage_gb_request v)
            x.total_local_storage_g_b );
        ( "LocalStorageTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_local_storage_types v)
            x.local_storage_types );
        ( "LocalStorage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_local_storage v) x.local_storage
        );
        ( "NetworkInterfaceCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_interface_count_request v)
            x.network_interface_count );
        ( "RequireHibernateSupport",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.require_hibernate_support );
        ( "BurstablePerformance",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_burstable_performance v)
            x.burstable_performance );
        ( "BareMetal",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_bare_metal v) x.bare_metal );
        ( "OnDemandMaxPricePercentageOverLowestPrice",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.on_demand_max_price_percentage_over_lowest_price );
        ( "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_spot_price_as_percentage_of_optimal_on_demand_price );
        ( "SpotMaxPricePercentageOverLowestPrice",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.spot_max_price_percentage_over_lowest_price );
        ( "InstanceGenerations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_instance_generations v)
            x.instance_generations );
        ( "ExcludedInstanceTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_excluded_instance_types v)
            x.excluded_instance_types );
        ( "MemoryGiBPerVCpu",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_memory_gi_b_per_v_cpu_request v)
            x.memory_gi_b_per_v_cpu );
        ( "CpuManufacturers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cpu_manufacturers v)
            x.cpu_manufacturers );
        ("MemoryMiB", jmespath_of_memory_mi_b_request x.memory_mi_b);
        ("VCpuCount", jmespath_of_v_cpu_count_request x.v_cpu_count);
      ]

  and jmespath_of_baseline_performance_factors_request (x : baseline_performance_factors_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Cpu",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cpu_performance_factor_request v)
            x.cpu );
      ]

  and jmespath_of_cpu_performance_factor_request (x : cpu_performance_factor_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "References",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_performance_factor_reference_set_request v)
            x.references );
      ]

  and jmespath_of_performance_factor_reference_set_request
      (x : performance_factor_reference_set_request) =
    Smaws_Lib.Jmespath.List
      (List.map (fun v -> jmespath_of_performance_factor_reference_request v) x)

  and jmespath_of_performance_factor_reference_request (x : performance_factor_reference_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InstanceFamily",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.instance_family );
      ]

  and jmespath_of_allowed_instance_types (x : allowed_instance_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_network_bandwidth_gbps_request (x : network_bandwidth_gbps_request) =
    Smaws_Lib.Jmespath.Object
      [
        ("Max", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.max);
        ("Min", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.min);
      ]

  and jmespath_of_accelerator_total_memory_mi_b_request (x : accelerator_total_memory_mi_b_request)
      =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ( "Min",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.min );
      ]

  and jmespath_of_accelerator_names (x : accelerator_names) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_accelerator_name v) x)

  and jmespath_of_accelerator_name (x : accelerator_name) =
    Smaws_Lib.Jmespath.String
      (match x with
      | VU9P -> "vu9p"
      | RADEON_PRO_V520 -> "radeon-pro-v520"
      | M60 -> "m60"
      | T4 -> "t4"
      | K80 -> "k80"
      | V100 -> "v100"
      | A100 -> "a100"
      | Unknown_value v -> v)

  and jmespath_of_accelerator_manufacturers (x : accelerator_manufacturers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_accelerator_manufacturer v) x)

  and jmespath_of_accelerator_manufacturer (x : accelerator_manufacturer) =
    Smaws_Lib.Jmespath.String
      (match x with
      | XILINX -> "xilinx"
      | AMAZON_WEB_SERVICES -> "amazon-web-services"
      | AMD -> "amd"
      | NVIDIA -> "nvidia"
      | Unknown_value v -> v)

  and jmespath_of_accelerator_count_request (x : accelerator_count_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ( "Min",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.min );
      ]

  and jmespath_of_accelerator_types (x : accelerator_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_accelerator_type v) x)

  and jmespath_of_accelerator_type (x : accelerator_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INFERENCE -> "inference"
      | FPGA -> "fpga"
      | GPU -> "gpu"
      | Unknown_value v -> v)

  and jmespath_of_baseline_ebs_bandwidth_mbps_request (x : baseline_ebs_bandwidth_mbps_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ( "Min",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.min );
      ]

  and jmespath_of_total_local_storage_gb_request (x : total_local_storage_gb_request) =
    Smaws_Lib.Jmespath.Object
      [
        ("Max", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.max);
        ("Min", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.min);
      ]

  and jmespath_of_local_storage_types (x : local_storage_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_local_storage_type v) x)

  and jmespath_of_local_storage_type (x : local_storage_type) =
    Smaws_Lib.Jmespath.String (match x with SSD -> "ssd" | HDD -> "hdd" | Unknown_value v -> v)

  and jmespath_of_local_storage (x : local_storage) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REQUIRED -> "required"
      | EXCLUDED -> "excluded"
      | INCLUDED -> "included"
      | Unknown_value v -> v)

  and jmespath_of_network_interface_count_request (x : network_interface_count_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ( "Min",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.min );
      ]

  and jmespath_of_burstable_performance (x : burstable_performance) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REQUIRED -> "required"
      | EXCLUDED -> "excluded"
      | INCLUDED -> "included"
      | Unknown_value v -> v)

  and jmespath_of_bare_metal (x : bare_metal) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REQUIRED -> "required"
      | EXCLUDED -> "excluded"
      | INCLUDED -> "included"
      | Unknown_value v -> v)

  and jmespath_of_instance_generations (x : instance_generations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_instance_generation v) x)

  and jmespath_of_instance_generation (x : instance_generation) =
    Smaws_Lib.Jmespath.String
      (match x with PREVIOUS -> "previous" | CURRENT -> "current" | Unknown_value v -> v)

  and jmespath_of_excluded_instance_types (x : excluded_instance_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_memory_gi_b_per_v_cpu_request (x : memory_gi_b_per_v_cpu_request) =
    Smaws_Lib.Jmespath.Object
      [
        ("Max", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.max);
        ("Min", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.min);
      ]

  and jmespath_of_cpu_manufacturers (x : cpu_manufacturers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cpu_manufacturer v) x)

  and jmespath_of_cpu_manufacturer (x : cpu_manufacturer) =
    Smaws_Lib.Jmespath.String
      (match x with
      | APPLE -> "apple"
      | AMAZON_WEB_SERVICES -> "amazon-web-services"
      | AMD -> "amd"
      | INTEL -> "intel"
      | Unknown_value v -> v)

  and jmespath_of_memory_mi_b_request (x : memory_mi_b_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ("Min", Smaws_Lib.Waiter.Convert.of_int x.min);
      ]

  and jmespath_of_v_cpu_count_request (x : v_cpu_count_request) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Max",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.max );
        ("Min", Smaws_Lib.Waiter.Convert.of_int x.min);
      ]

  let group_exists =
    {
      Smaws_Lib.Waiter.name = "GroupExists";
      operation = DescribeAutoScalingGroups.operation;
      to_jmespath = jmespath_of_auto_scaling_groups_type;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(AutoScalingGroups) > `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(AutoScalingGroups) > `0`";
                  expected = "false";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_group_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait group_exists input

  let group_in_service =
    {
      Smaws_Lib.Waiter.name = "GroupInService";
      operation = DescribeAutoScalingGroups.operation;
      to_jmespath = jmespath_of_auto_scaling_groups_type;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path =
                    "contains(AutoScalingGroups[].[length(Instances[?LifecycleState=='InService']) \
                     >= MinSize][], `false`)";
                  expected = "false";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path =
                    "contains(AutoScalingGroups[].[length(Instances[?LifecycleState=='InService']) \
                     >= MinSize][], `false`)";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_group_in_service context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait group_in_service input

  let group_not_exists =
    {
      Smaws_Lib.Waiter.name = "GroupNotExists";
      operation = DescribeAutoScalingGroups.operation;
      to_jmespath = jmespath_of_auto_scaling_groups_type;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(AutoScalingGroups) > `0`";
                  expected = "false";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(AutoScalingGroups) > `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_group_not_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait group_not_exists input
end
