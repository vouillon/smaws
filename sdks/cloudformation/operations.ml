open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module ActivateOrganizationsAccess = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : activate_organizations_access_input) -> [])
      ~input_serializer:(fun (request : activate_organizations_access_input) ->
        activate_organizations_access_input_to_query [] request)
      ~action:"ActivateOrganizationsAccess"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:activate_organizations_access_output_of_xml ~error_deserializer

  let request context (request : activate_organizations_access_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_organizations_access_input) =
    Smaws_Lib.Direct.call context operation request
end

module ActivateType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : activate_type_input) -> [])
      ~input_serializer:(fun (request : activate_type_input) ->
        activate_type_input_to_query [] request)
      ~action:"ActivateType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:activate_type_output_of_xml ~error_deserializer

  let request context (request : activate_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDescribeTypeConfigurations = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeConfigurationNotFoundException _ ->
        "com.amazonaws.cloudformation#TypeConfigurationNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeConfigurationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_configuration_not_found_exception_of_xml
        with
        | Ok s -> `TypeConfigurationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : batch_describe_type_configurations_input) -> [])
      ~input_serializer:(fun (request : batch_describe_type_configurations_input) ->
        batch_describe_type_configurations_input_to_query [] request)
      ~action:"BatchDescribeTypeConfigurations"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:batch_describe_type_configurations_output_of_xml ~error_deserializer

  let request context (request : batch_describe_type_configurations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_describe_type_configurations_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelUpdateStack = struct
  let error_to_string = function
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : cancel_update_stack_input) -> [])
      ~input_serializer:(fun (request : cancel_update_stack_input) ->
        cancel_update_stack_input_to_query [] request)
      ~action:"CancelUpdateStack"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : cancel_update_stack_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_update_stack_input) =
    Smaws_Lib.Direct.call context operation request
end

module ContinueUpdateRollback = struct
  let error_to_string = function
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : continue_update_rollback_input) -> [])
      ~input_serializer:(fun (request : continue_update_rollback_input) ->
        continue_update_rollback_input_to_query [] request)
      ~action:"ContinueUpdateRollback"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:continue_update_rollback_output_of_xml ~error_deserializer

  let request context (request : continue_update_rollback_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : continue_update_rollback_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateChangeSet = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudformation#AlreadyExistsException"
    | `InsufficientCapabilitiesException _ ->
        "com.amazonaws.cloudformation#InsufficientCapabilitiesException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_exception_of_xml
        with
        | Ok s -> `AlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCapabilitiesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_capabilities_exception_of_xml
        with
        | Ok s -> `InsufficientCapabilitiesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_change_set_input) -> [])
      ~input_serializer:(fun (request : create_change_set_input) ->
        create_change_set_input_to_query [] request)
      ~action:"CreateChangeSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:create_change_set_output_of_xml ~error_deserializer

  let request context (request : create_change_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_change_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGeneratedTemplate = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudformation#AlreadyExistsException"
    | `ConcurrentResourcesLimitExceededException _ ->
        "com.amazonaws.cloudformation#ConcurrentResourcesLimitExceededException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_exception_of_xml
        with
        | Ok s -> `AlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConcurrentResourcesLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_resources_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ConcurrentResourcesLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_generated_template_input) -> [])
      ~input_serializer:(fun (request : create_generated_template_input) ->
        create_generated_template_input_to_query [] request)
      ~action:"CreateGeneratedTemplate"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:create_generated_template_output_of_xml ~error_deserializer

  let request context (request : create_generated_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_generated_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStack = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudformation#AlreadyExistsException"
    | `InsufficientCapabilitiesException _ ->
        "com.amazonaws.cloudformation#InsufficientCapabilitiesException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_exception_of_xml
        with
        | Ok s -> `AlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCapabilitiesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_capabilities_exception_of_xml
        with
        | Ok s -> `InsufficientCapabilitiesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_stack_input) -> [])
      ~input_serializer:(fun (request : create_stack_input) ->
        create_stack_input_to_query [] request)
      ~action:"CreateStack" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:create_stack_output_of_xml ~error_deserializer

  let request context (request : create_stack_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stack_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStackInstances = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | `OperationIdAlreadyExistsException _ ->
        "com.amazonaws.cloudformation#OperationIdAlreadyExistsException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | `StaleRequestException _ -> "com.amazonaws.cloudformation#StaleRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationIdAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_id_already_exists_exception_of_xml
        with
        | Ok s -> `OperationIdAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_request_exception_of_xml
        with
        | Ok s -> `StaleRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_stack_instances_input) -> [])
      ~input_serializer:(fun (request : create_stack_instances_input) ->
        create_stack_instances_input_to_query [] request)
      ~action:"CreateStackInstances"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:create_stack_instances_output_of_xml ~error_deserializer

  let request context (request : create_stack_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stack_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStackRefactor = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_stack_refactor_input) -> [])
      ~input_serializer:(fun (request : create_stack_refactor_input) ->
        create_stack_refactor_input_to_query [] request)
      ~action:"CreateStackRefactor"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:create_stack_refactor_output_of_xml ~error_deserializer

  let request context (request : create_stack_refactor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stack_refactor_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStackSet = struct
  let error_to_string = function
    | `CreatedButModifiedException _ -> "com.amazonaws.cloudformation#CreatedButModifiedException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | `NameAlreadyExistsException _ -> "com.amazonaws.cloudformation#NameAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CreatedButModifiedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:created_but_modified_exception_of_xml
        with
        | Ok s -> `CreatedButModifiedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NameAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:name_already_exists_exception_of_xml
        with
        | Ok s -> `NameAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_stack_set_input) -> [])
      ~input_serializer:(fun (request : create_stack_set_input) ->
        create_stack_set_input_to_query [] request)
      ~action:"CreateStackSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:create_stack_set_output_of_xml ~error_deserializer

  let request context (request : create_stack_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stack_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivateOrganizationsAccess = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deactivate_organizations_access_input) -> [])
      ~input_serializer:(fun (request : deactivate_organizations_access_input) ->
        deactivate_organizations_access_input_to_query [] request)
      ~action:"DeactivateOrganizationsAccess"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:deactivate_organizations_access_output_of_xml ~error_deserializer

  let request context (request : deactivate_organizations_access_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_organizations_access_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivateType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deactivate_type_input) -> [])
      ~input_serializer:(fun (request : deactivate_type_input) ->
        deactivate_type_input_to_query [] request)
      ~action:"DeactivateType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:deactivate_type_output_of_xml ~error_deserializer

  let request context (request : deactivate_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteChangeSet = struct
  let error_to_string = function
    | `InvalidChangeSetStatusException _ ->
        "com.amazonaws.cloudformation#InvalidChangeSetStatusException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidChangeSetStatus" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_change_set_status_exception_of_xml
        with
        | Ok s -> `InvalidChangeSetStatusException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_change_set_input) -> [])
      ~input_serializer:(fun (request : delete_change_set_input) ->
        delete_change_set_input_to_query [] request)
      ~action:"DeleteChangeSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:delete_change_set_output_of_xml ~error_deserializer

  let request context (request : delete_change_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_change_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGeneratedTemplate = struct
  let error_to_string = function
    | `ConcurrentResourcesLimitExceededException _ ->
        "com.amazonaws.cloudformation#ConcurrentResourcesLimitExceededException"
    | `GeneratedTemplateNotFoundException _ ->
        "com.amazonaws.cloudformation#GeneratedTemplateNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentResourcesLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_resources_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ConcurrentResourcesLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GeneratedTemplateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:generated_template_not_found_exception_of_xml
        with
        | Ok s -> `GeneratedTemplateNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_generated_template_input) -> [])
      ~input_serializer:(fun (request : delete_generated_template_input) ->
        delete_generated_template_input_to_query [] request)
      ~action:"DeleteGeneratedTemplate"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_generated_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_generated_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStack = struct
  let error_to_string = function
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_stack_input) -> [])
      ~input_serializer:(fun (request : delete_stack_input) ->
        delete_stack_input_to_query [] request)
      ~action:"DeleteStack" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_stack_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stack_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStackInstances = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationIdAlreadyExistsException _ ->
        "com.amazonaws.cloudformation#OperationIdAlreadyExistsException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | `StaleRequestException _ -> "com.amazonaws.cloudformation#StaleRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationIdAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_id_already_exists_exception_of_xml
        with
        | Ok s -> `OperationIdAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_request_exception_of_xml
        with
        | Ok s -> `StaleRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_stack_instances_input) -> [])
      ~input_serializer:(fun (request : delete_stack_instances_input) ->
        delete_stack_instances_input_to_query [] request)
      ~action:"DeleteStackInstances"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:delete_stack_instances_output_of_xml ~error_deserializer

  let request context (request : delete_stack_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stack_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStackSet = struct
  let error_to_string = function
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackSetNotEmptyException _ -> "com.amazonaws.cloudformation#StackSetNotEmptyException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotEmptyException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_empty_exception_of_xml
        with
        | Ok s -> `StackSetNotEmptyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_stack_set_input) -> [])
      ~input_serializer:(fun (request : delete_stack_set_input) ->
        delete_stack_set_input_to_query [] request)
      ~action:"DeleteStackSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:delete_stack_set_output_of_xml ~error_deserializer

  let request context (request : delete_stack_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stack_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deregister_type_input) -> [])
      ~input_serializer:(fun (request : deregister_type_input) ->
        deregister_type_input_to_query [] request)
      ~action:"DeregisterType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:deregister_type_output_of_xml ~error_deserializer

  let request context (request : deregister_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountLimits = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_account_limits_input) -> [])
      ~input_serializer:(fun (request : describe_account_limits_input) ->
        describe_account_limits_input_to_query [] request)
      ~action:"DescribeAccountLimits"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_account_limits_output_of_xml ~error_deserializer

  let request context (request : describe_account_limits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_limits_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_account_limits_input) (output : describe_account_limits_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : describe_account_limits_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_account_limits_output) =
    match output.account_limits with Some items -> items | None -> []
end

module DescribeChangeSet = struct
  let error_to_string = function
    | `ChangeSetNotFoundException _ -> "com.amazonaws.cloudformation#ChangeSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ChangeSetNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:change_set_not_found_exception_of_xml
        with
        | Ok s -> `ChangeSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_change_set_input) -> [])
      ~input_serializer:(fun (request : describe_change_set_input) ->
        describe_change_set_input_to_query [] request)
      ~action:"DescribeChangeSet"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_change_set_output_of_xml ~error_deserializer

  let request context (request : describe_change_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_change_set_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_change_set_input) (output : describe_change_set_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_change_set_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_change_set_output) =
    match output.changes with Some items -> items | None -> []
end

module DescribeChangeSetHooks = struct
  let error_to_string = function
    | `ChangeSetNotFoundException _ -> "com.amazonaws.cloudformation#ChangeSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ChangeSetNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:change_set_not_found_exception_of_xml
        with
        | Ok s -> `ChangeSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_change_set_hooks_input) -> [])
      ~input_serializer:(fun (request : describe_change_set_hooks_input) ->
        describe_change_set_hooks_input_to_query [] request)
      ~action:"DescribeChangeSetHooks"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_change_set_hooks_output_of_xml ~error_deserializer

  let request context (request : describe_change_set_hooks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_change_set_hooks_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEvents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_events_input) -> [])
      ~input_serializer:(fun (request : describe_events_input) ->
        describe_events_input_to_query [] request)
      ~action:"DescribeEvents" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:describe_events_output_of_xml ~error_deserializer

  let request context (request : describe_events_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_input) (output : describe_events_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_events_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_events_output) =
    match output.operation_events with Some items -> items | None -> []
end

module DescribeGeneratedTemplate = struct
  let error_to_string = function
    | `GeneratedTemplateNotFoundException _ ->
        "com.amazonaws.cloudformation#GeneratedTemplateNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GeneratedTemplateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:generated_template_not_found_exception_of_xml
        with
        | Ok s -> `GeneratedTemplateNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_generated_template_input) -> [])
      ~input_serializer:(fun (request : describe_generated_template_input) ->
        describe_generated_template_input_to_query [] request)
      ~action:"DescribeGeneratedTemplate"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_generated_template_output_of_xml ~error_deserializer

  let request context (request : describe_generated_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_generated_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOrganizationsAccess = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_organizations_access_input) -> [])
      ~input_serializer:(fun (request : describe_organizations_access_input) ->
        describe_organizations_access_input_to_query [] request)
      ~action:"DescribeOrganizationsAccess"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_organizations_access_output_of_xml ~error_deserializer

  let request context (request : describe_organizations_access_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_organizations_access_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePublisher = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_publisher_input) -> [])
      ~input_serializer:(fun (request : describe_publisher_input) ->
        describe_publisher_input_to_query [] request)
      ~action:"DescribePublisher"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_publisher_output_of_xml ~error_deserializer

  let request context (request : describe_publisher_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_publisher_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourceScan = struct
  let error_to_string = function
    | `ResourceScanNotFoundException _ ->
        "com.amazonaws.cloudformation#ResourceScanNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceScanNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_not_found_exception_of_xml
        with
        | Ok s -> `ResourceScanNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_resource_scan_input) -> [])
      ~input_serializer:(fun (request : describe_resource_scan_input) ->
        describe_resource_scan_input_to_query [] request)
      ~action:"DescribeResourceScan"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_resource_scan_output_of_xml ~error_deserializer

  let request context (request : describe_resource_scan_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_scan_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackDriftDetectionStatus = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_drift_detection_status_input) -> [])
      ~input_serializer:(fun (request : describe_stack_drift_detection_status_input) ->
        describe_stack_drift_detection_status_input_to_query [] request)
      ~action:"DescribeStackDriftDetectionStatus"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_drift_detection_status_output_of_xml ~error_deserializer

  let request context (request : describe_stack_drift_detection_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_drift_detection_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackEvents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_events_input) -> [])
      ~input_serializer:(fun (request : describe_stack_events_input) ->
        describe_stack_events_input_to_query [] request)
      ~action:"DescribeStackEvents"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_events_output_of_xml ~error_deserializer

  let request context (request : describe_stack_events_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_events_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_stack_events_input) (output : describe_stack_events_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_stack_events_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_stack_events_output) =
    match output.stack_events with Some items -> items | None -> []
end

module DescribeStackInstance = struct
  let error_to_string = function
    | `StackInstanceNotFoundException _ ->
        "com.amazonaws.cloudformation#StackInstanceNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackInstanceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_instance_not_found_exception_of_xml
        with
        | Ok s -> `StackInstanceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_instance_input) -> [])
      ~input_serializer:(fun (request : describe_stack_instance_input) ->
        describe_stack_instance_input_to_query [] request)
      ~action:"DescribeStackInstance"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_instance_output_of_xml ~error_deserializer

  let request context (request : describe_stack_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackRefactor = struct
  let error_to_string = function
    | `StackRefactorNotFoundException _ ->
        "com.amazonaws.cloudformation#StackRefactorNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackRefactorNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_refactor_not_found_exception_of_xml
        with
        | Ok s -> `StackRefactorNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_refactor_input) -> [])
      ~input_serializer:(fun (request : describe_stack_refactor_input) ->
        describe_stack_refactor_input_to_query [] request)
      ~action:"DescribeStackRefactor"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_refactor_output_of_xml ~error_deserializer

  let request context (request : describe_stack_refactor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_refactor_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackResource = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_resource_input) -> [])
      ~input_serializer:(fun (request : describe_stack_resource_input) ->
        describe_stack_resource_input_to_query [] request)
      ~action:"DescribeStackResource"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_resource_output_of_xml ~error_deserializer

  let request context (request : describe_stack_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackResourceDrifts = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_resource_drifts_input) -> [])
      ~input_serializer:(fun (request : describe_stack_resource_drifts_input) ->
        describe_stack_resource_drifts_input_to_query [] request)
      ~action:"DescribeStackResourceDrifts"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_resource_drifts_output_of_xml ~error_deserializer

  let request context (request : describe_stack_resource_drifts_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_resource_drifts_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_stack_resource_drifts_input)
          (output : describe_stack_resource_drifts_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_stack_resource_drifts_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeStackResources = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_resources_input) -> [])
      ~input_serializer:(fun (request : describe_stack_resources_input) ->
        describe_stack_resources_input_to_query [] request)
      ~action:"DescribeStackResources"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_resources_output_of_xml ~error_deserializer

  let request context (request : describe_stack_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_resources_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackSet = struct
  let error_to_string = function
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_set_input) -> [])
      ~input_serializer:(fun (request : describe_stack_set_input) ->
        describe_stack_set_input_to_query [] request)
      ~action:"DescribeStackSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:describe_stack_set_output_of_xml ~error_deserializer

  let request context (request : describe_stack_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStackSetOperation = struct
  let error_to_string = function
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stack_set_operation_input) -> [])
      ~input_serializer:(fun (request : describe_stack_set_operation_input) ->
        describe_stack_set_operation_input_to_query [] request)
      ~action:"DescribeStackSetOperation"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_stack_set_operation_output_of_xml ~error_deserializer

  let request context (request : describe_stack_set_operation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stack_set_operation_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStacks = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_stacks_input) -> [])
      ~input_serializer:(fun (request : describe_stacks_input) ->
        describe_stacks_input_to_query [] request)
      ~action:"DescribeStacks" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:describe_stacks_output_of_xml ~error_deserializer

  let request context (request : describe_stacks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stacks_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_stacks_input) (output : describe_stacks_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_stacks_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_stacks_output) =
    match output.stacks with Some items -> items | None -> []
end

module DescribeType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_type_input) -> [])
      ~input_serializer:(fun (request : describe_type_input) ->
        describe_type_input_to_query [] request)
      ~action:"DescribeType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:describe_type_output_of_xml ~error_deserializer

  let request context (request : describe_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTypeRegistration = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_type_registration_input) -> [])
      ~input_serializer:(fun (request : describe_type_registration_input) ->
        describe_type_registration_input_to_query [] request)
      ~action:"DescribeTypeRegistration"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:describe_type_registration_output_of_xml ~error_deserializer

  let request context (request : describe_type_registration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_type_registration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DetectStackDrift = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detect_stack_drift_input) -> [])
      ~input_serializer:(fun (request : detect_stack_drift_input) ->
        detect_stack_drift_input_to_query [] request)
      ~action:"DetectStackDrift" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:detect_stack_drift_output_of_xml ~error_deserializer

  let request context (request : detect_stack_drift_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_stack_drift_input) =
    Smaws_Lib.Direct.call context operation request
end

module DetectStackResourceDrift = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detect_stack_resource_drift_input) -> [])
      ~input_serializer:(fun (request : detect_stack_resource_drift_input) ->
        detect_stack_resource_drift_input_to_query [] request)
      ~action:"DetectStackResourceDrift"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:detect_stack_resource_drift_output_of_xml ~error_deserializer

  let request context (request : detect_stack_resource_drift_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_stack_resource_drift_input) =
    Smaws_Lib.Direct.call context operation request
end

module DetectStackSetDrift = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detect_stack_set_drift_input) -> [])
      ~input_serializer:(fun (request : detect_stack_set_drift_input) ->
        detect_stack_set_drift_input_to_query [] request)
      ~action:"DetectStackSetDrift"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:detect_stack_set_drift_output_of_xml ~error_deserializer

  let request context (request : detect_stack_set_drift_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_stack_set_drift_input) =
    Smaws_Lib.Direct.call context operation request
end

module EstimateTemplateCost = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : estimate_template_cost_input) -> [])
      ~input_serializer:(fun (request : estimate_template_cost_input) ->
        estimate_template_cost_input_to_query [] request)
      ~action:"EstimateTemplateCost"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:estimate_template_cost_output_of_xml ~error_deserializer

  let request context (request : estimate_template_cost_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : estimate_template_cost_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteChangeSet = struct
  let error_to_string = function
    | `ChangeSetNotFoundException _ -> "com.amazonaws.cloudformation#ChangeSetNotFoundException"
    | `InsufficientCapabilitiesException _ ->
        "com.amazonaws.cloudformation#InsufficientCapabilitiesException"
    | `InvalidChangeSetStatusException _ ->
        "com.amazonaws.cloudformation#InvalidChangeSetStatusException"
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ChangeSetNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:change_set_not_found_exception_of_xml
        with
        | Ok s -> `ChangeSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCapabilitiesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_capabilities_exception_of_xml
        with
        | Ok s -> `InsufficientCapabilitiesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidChangeSetStatus" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_change_set_status_exception_of_xml
        with
        | Ok s -> `InvalidChangeSetStatusException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : execute_change_set_input) -> [])
      ~input_serializer:(fun (request : execute_change_set_input) ->
        execute_change_set_input_to_query [] request)
      ~action:"ExecuteChangeSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:execute_change_set_output_of_xml ~error_deserializer

  let request context (request : execute_change_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_change_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteStackRefactor = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : execute_stack_refactor_input) -> [])
      ~input_serializer:(fun (request : execute_stack_refactor_input) ->
        execute_stack_refactor_input_to_query [] request)
      ~action:"ExecuteStackRefactor"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : execute_stack_refactor_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_stack_refactor_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetGeneratedTemplate = struct
  let error_to_string = function
    | `GeneratedTemplateNotFoundException _ ->
        "com.amazonaws.cloudformation#GeneratedTemplateNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GeneratedTemplateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:generated_template_not_found_exception_of_xml
        with
        | Ok s -> `GeneratedTemplateNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_generated_template_input) -> [])
      ~input_serializer:(fun (request : get_generated_template_input) ->
        get_generated_template_input_to_query [] request)
      ~action:"GetGeneratedTemplate"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:get_generated_template_output_of_xml ~error_deserializer

  let request context (request : get_generated_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_generated_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetHookResult = struct
  let error_to_string = function
    | `HookResultNotFoundException _ -> "com.amazonaws.cloudformation#HookResultNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "HookResultNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:hook_result_not_found_exception_of_xml
        with
        | Ok s -> `HookResultNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_hook_result_input) -> [])
      ~input_serializer:(fun (request : get_hook_result_input) ->
        get_hook_result_input_to_query [] request)
      ~action:"GetHookResult" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:get_hook_result_output_of_xml ~error_deserializer

  let request context (request : get_hook_result_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_hook_result_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetStackPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_stack_policy_input) -> [])
      ~input_serializer:(fun (request : get_stack_policy_input) ->
        get_stack_policy_input_to_query [] request)
      ~action:"GetStackPolicy" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:get_stack_policy_output_of_xml ~error_deserializer

  let request context (request : get_stack_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_stack_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTemplate = struct
  let error_to_string = function
    | `ChangeSetNotFoundException _ -> "com.amazonaws.cloudformation#ChangeSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ChangeSetNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:change_set_not_found_exception_of_xml
        with
        | Ok s -> `ChangeSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_template_input) -> [])
      ~input_serializer:(fun (request : get_template_input) ->
        get_template_input_to_query [] request)
      ~action:"GetTemplate" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:get_template_output_of_xml ~error_deserializer

  let request context (request : get_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTemplateSummary = struct
  let error_to_string = function
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_template_summary_input) -> [])
      ~input_serializer:(fun (request : get_template_summary_input) ->
        get_template_summary_input_to_query [] request)
      ~action:"GetTemplateSummary"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:get_template_summary_output_of_xml ~error_deserializer

  let request context (request : get_template_summary_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_template_summary_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportStacksToStackSet = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | `OperationIdAlreadyExistsException _ ->
        "com.amazonaws.cloudformation#OperationIdAlreadyExistsException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackNotFoundException _ -> "com.amazonaws.cloudformation#StackNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | `StaleRequestException _ -> "com.amazonaws.cloudformation#StaleRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationIdAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_id_already_exists_exception_of_xml
        with
        | Ok s -> `OperationIdAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_not_found_exception_of_xml
        with
        | Ok s -> `StackNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_request_exception_of_xml
        with
        | Ok s -> `StaleRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : import_stacks_to_stack_set_input) -> [])
      ~input_serializer:(fun (request : import_stacks_to_stack_set_input) ->
        import_stacks_to_stack_set_input_to_query [] request)
      ~action:"ImportStacksToStackSet"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:import_stacks_to_stack_set_output_of_xml ~error_deserializer

  let request context (request : import_stacks_to_stack_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_stacks_to_stack_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListChangeSets = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_change_sets_input) -> [])
      ~input_serializer:(fun (request : list_change_sets_input) ->
        list_change_sets_input_to_query [] request)
      ~action:"ListChangeSets" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_change_sets_output_of_xml ~error_deserializer

  let request context (request : list_change_sets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_change_sets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_change_sets_input) (output : list_change_sets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_change_sets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_change_sets_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListExports = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_exports_input) -> [])
      ~input_serializer:(fun (request : list_exports_input) ->
        list_exports_input_to_query [] request)
      ~action:"ListExports" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_exports_output_of_xml ~error_deserializer

  let request context (request : list_exports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_exports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_exports_input) (output : list_exports_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { next_token = Some token });
    }

  let pages context (input : list_exports_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_exports_output) =
    match output.exports with Some items -> items | None -> []
end

module ListGeneratedTemplates = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_generated_templates_input) -> [])
      ~input_serializer:(fun (request : list_generated_templates_input) ->
        list_generated_templates_input_to_query [] request)
      ~action:"ListGeneratedTemplates"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_generated_templates_output_of_xml ~error_deserializer

  let request context (request : list_generated_templates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_generated_templates_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_generated_templates_input) (output : list_generated_templates_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_generated_templates_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_generated_templates_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListHookResults = struct
  let error_to_string = function
    | `HookResultNotFoundException _ -> "com.amazonaws.cloudformation#HookResultNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "HookResultNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:hook_result_not_found_exception_of_xml
        with
        | Ok s -> `HookResultNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_hook_results_input) -> [])
      ~input_serializer:(fun (request : list_hook_results_input) ->
        list_hook_results_input_to_query [] request)
      ~action:"ListHookResults" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_hook_results_output_of_xml ~error_deserializer

  let request context (request : list_hook_results_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hook_results_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListImports = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_imports_input) -> [])
      ~input_serializer:(fun (request : list_imports_input) ->
        list_imports_input_to_query [] request)
      ~action:"ListImports" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_imports_output_of_xml ~error_deserializer

  let request context (request : list_imports_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_imports_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_imports_input) (output : list_imports_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_imports_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_imports_output) =
    match output.imports with Some items -> items | None -> []
end

module ListResourceScanRelatedResources = struct
  let error_to_string = function
    | `ResourceScanInProgressException _ ->
        "com.amazonaws.cloudformation#ResourceScanInProgressException"
    | `ResourceScanNotFoundException _ ->
        "com.amazonaws.cloudformation#ResourceScanNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceScanInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_in_progress_exception_of_xml
        with
        | Ok s -> `ResourceScanInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceScanNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_not_found_exception_of_xml
        with
        | Ok s -> `ResourceScanNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_resource_scan_related_resources_input) -> [])
      ~input_serializer:(fun (request : list_resource_scan_related_resources_input) ->
        list_resource_scan_related_resources_input_to_query [] request)
      ~action:"ListResourceScanRelatedResources"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_resource_scan_related_resources_output_of_xml ~error_deserializer

  let request context (request : list_resource_scan_related_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_scan_related_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_scan_related_resources_input)
          (output : list_resource_scan_related_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_scan_related_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_scan_related_resources_output) =
    match output.related_resources with Some items -> items | None -> []
end

module ListResourceScanResources = struct
  let error_to_string = function
    | `ResourceScanInProgressException _ ->
        "com.amazonaws.cloudformation#ResourceScanInProgressException"
    | `ResourceScanNotFoundException _ ->
        "com.amazonaws.cloudformation#ResourceScanNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceScanInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_in_progress_exception_of_xml
        with
        | Ok s -> `ResourceScanInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceScanNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_not_found_exception_of_xml
        with
        | Ok s -> `ResourceScanNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_resource_scan_resources_input) -> [])
      ~input_serializer:(fun (request : list_resource_scan_resources_input) ->
        list_resource_scan_resources_input_to_query [] request)
      ~action:"ListResourceScanResources"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_resource_scan_resources_output_of_xml ~error_deserializer

  let request context (request : list_resource_scan_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_scan_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_scan_resources_input)
          (output : list_resource_scan_resources_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_scan_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_scan_resources_output) =
    match output.resources with Some items -> items | None -> []
end

module ListResourceScans = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_resource_scans_input) -> [])
      ~input_serializer:(fun (request : list_resource_scans_input) ->
        list_resource_scans_input_to_query [] request)
      ~action:"ListResourceScans"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_resource_scans_output_of_xml ~error_deserializer

  let request context (request : list_resource_scans_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_scans_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_scans_input) (output : list_resource_scans_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_resource_scans_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_scans_output) =
    match output.resource_scan_summaries with Some items -> items | None -> []
end

module ListStackInstanceResourceDrifts = struct
  let error_to_string = function
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | `StackInstanceNotFoundException _ ->
        "com.amazonaws.cloudformation#StackInstanceNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackInstanceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_instance_not_found_exception_of_xml
        with
        | Ok s -> `StackInstanceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_instance_resource_drifts_input) -> [])
      ~input_serializer:(fun (request : list_stack_instance_resource_drifts_input) ->
        list_stack_instance_resource_drifts_input_to_query [] request)
      ~action:"ListStackInstanceResourceDrifts"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_instance_resource_drifts_output_of_xml ~error_deserializer

  let request context (request : list_stack_instance_resource_drifts_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_instance_resource_drifts_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStackInstances = struct
  let error_to_string = function
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_instances_input) -> [])
      ~input_serializer:(fun (request : list_stack_instances_input) ->
        list_stack_instances_input_to_query [] request)
      ~action:"ListStackInstances"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_instances_output_of_xml ~error_deserializer

  let request context (request : list_stack_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_instances_input) (output : list_stack_instances_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_instances_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListStackRefactorActions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_refactor_actions_input) -> [])
      ~input_serializer:(fun (request : list_stack_refactor_actions_input) ->
        list_stack_refactor_actions_input_to_query [] request)
      ~action:"ListStackRefactorActions"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_refactor_actions_output_of_xml ~error_deserializer

  let request context (request : list_stack_refactor_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_refactor_actions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_refactor_actions_input)
          (output : list_stack_refactor_actions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_refactor_actions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_refactor_actions_output) =
    match Some output.stack_refactor_actions with Some items -> items | None -> []
end

module ListStackRefactors = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_refactors_input) -> [])
      ~input_serializer:(fun (request : list_stack_refactors_input) ->
        list_stack_refactors_input_to_query [] request)
      ~action:"ListStackRefactors"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_refactors_output_of_xml ~error_deserializer

  let request context (request : list_stack_refactors_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_refactors_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_refactors_input) (output : list_stack_refactors_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_refactors_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_refactors_output) =
    match Some output.stack_refactor_summaries with Some items -> items | None -> []
end

module ListStackResources = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_resources_input) -> [])
      ~input_serializer:(fun (request : list_stack_resources_input) ->
        list_stack_resources_input_to_query [] request)
      ~action:"ListStackResources"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_resources_output_of_xml ~error_deserializer

  let request context (request : list_stack_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_resources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_resources_input) (output : list_stack_resources_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_resources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_resources_output) =
    match output.stack_resource_summaries with Some items -> items | None -> []
end

module ListStackSetAutoDeploymentTargets = struct
  let error_to_string = function
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_set_auto_deployment_targets_input) -> [])
      ~input_serializer:(fun (request : list_stack_set_auto_deployment_targets_input) ->
        list_stack_set_auto_deployment_targets_input_to_query [] request)
      ~action:"ListStackSetAutoDeploymentTargets"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_set_auto_deployment_targets_output_of_xml ~error_deserializer

  let request context (request : list_stack_set_auto_deployment_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_set_auto_deployment_targets_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStackSetOperationResults = struct
  let error_to_string = function
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_set_operation_results_input) -> [])
      ~input_serializer:(fun (request : list_stack_set_operation_results_input) ->
        list_stack_set_operation_results_input_to_query [] request)
      ~action:"ListStackSetOperationResults"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_set_operation_results_output_of_xml ~error_deserializer

  let request context (request : list_stack_set_operation_results_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_set_operation_results_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_set_operation_results_input)
          (output : list_stack_set_operation_results_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_set_operation_results_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_set_operation_results_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListStackSetOperations = struct
  let error_to_string = function
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_set_operations_input) -> [])
      ~input_serializer:(fun (request : list_stack_set_operations_input) ->
        list_stack_set_operations_input_to_query [] request)
      ~action:"ListStackSetOperations"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_stack_set_operations_output_of_xml ~error_deserializer

  let request context (request : list_stack_set_operations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_set_operations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_set_operations_input)
          (output : list_stack_set_operations_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_set_operations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_set_operations_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListStackSets = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stack_sets_input) -> [])
      ~input_serializer:(fun (request : list_stack_sets_input) ->
        list_stack_sets_input_to_query [] request)
      ~action:"ListStackSets" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_stack_sets_output_of_xml ~error_deserializer

  let request context (request : list_stack_sets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stack_sets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stack_sets_input) (output : list_stack_sets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stack_sets_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stack_sets_output) =
    match output.summaries with Some items -> items | None -> []
end

module ListStacks = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_stacks_input) -> [])
      ~input_serializer:(fun (request : list_stacks_input) -> list_stacks_input_to_query [] request)
      ~action:"ListStacks" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_stacks_output_of_xml ~error_deserializer

  let request context (request : list_stacks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stacks_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stacks_input) (output : list_stacks_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stacks_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_stacks_output) =
    match output.stack_summaries with Some items -> items | None -> []
end

module ListTypeRegistrations = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_type_registrations_input) -> [])
      ~input_serializer:(fun (request : list_type_registrations_input) ->
        list_type_registrations_input_to_query [] request)
      ~action:"ListTypeRegistrations"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:list_type_registrations_output_of_xml ~error_deserializer

  let request context (request : list_type_registrations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_type_registrations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_type_registrations_input) (output : list_type_registrations_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_type_registrations_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTypeVersions = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_type_versions_input) -> [])
      ~input_serializer:(fun (request : list_type_versions_input) ->
        list_type_versions_input_to_query [] request)
      ~action:"ListTypeVersions" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_type_versions_output_of_xml ~error_deserializer

  let request context (request : list_type_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_type_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_type_versions_input) (output : list_type_versions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_type_versions_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTypes = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_types_input) -> [])
      ~input_serializer:(fun (request : list_types_input) -> list_types_input_to_query [] request)
      ~action:"ListTypes" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:list_types_output_of_xml ~error_deserializer

  let request context (request : list_types_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_types_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_types_input) (output : list_types_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_types_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_types_output) =
    match output.type_summaries with Some items -> items | None -> []
end

module PublishType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : publish_type_input) -> [])
      ~input_serializer:(fun (request : publish_type_input) ->
        publish_type_input_to_query [] request)
      ~action:"PublishType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:publish_type_output_of_xml ~error_deserializer

  let request context (request : publish_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : publish_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module RecordHandlerProgress = struct
  let error_to_string = function
    | `InvalidStateTransitionException _ ->
        "com.amazonaws.cloudformation#InvalidStateTransitionException"
    | `OperationStatusCheckFailedException _ ->
        "com.amazonaws.cloudformation#OperationStatusCheckFailedException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidStateTransition" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_state_transition_exception_of_xml
        with
        | Ok s -> `InvalidStateTransitionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConditionalCheckFailed" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_status_check_failed_exception_of_xml
        with
        | Ok s -> `OperationStatusCheckFailedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : record_handler_progress_input) -> [])
      ~input_serializer:(fun (request : record_handler_progress_input) ->
        record_handler_progress_input_to_query [] request)
      ~action:"RecordHandlerProgress"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:record_handler_progress_output_of_xml ~error_deserializer

  let request context (request : record_handler_progress_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : record_handler_progress_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterPublisher = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : register_publisher_input) -> [])
      ~input_serializer:(fun (request : register_publisher_input) ->
        register_publisher_input_to_query [] request)
      ~action:"RegisterPublisher"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:register_publisher_output_of_xml ~error_deserializer

  let request context (request : register_publisher_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_publisher_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : register_type_input) -> [])
      ~input_serializer:(fun (request : register_type_input) ->
        register_type_input_to_query [] request)
      ~action:"RegisterType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:register_type_output_of_xml ~error_deserializer

  let request context (request : register_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module RollbackStack = struct
  let error_to_string = function
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : rollback_stack_input) -> [])
      ~input_serializer:(fun (request : rollback_stack_input) ->
        rollback_stack_input_to_query [] request)
      ~action:"RollbackStack" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:rollback_stack_output_of_xml ~error_deserializer

  let request context (request : rollback_stack_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rollback_stack_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetStackPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_stack_policy_input) -> [])
      ~input_serializer:(fun (request : set_stack_policy_input) ->
        set_stack_policy_input_to_query [] request)
      ~action:"SetStackPolicy" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_stack_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_stack_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetTypeConfiguration = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_type_configuration_input) -> [])
      ~input_serializer:(fun (request : set_type_configuration_input) ->
        set_type_configuration_input_to_query [] request)
      ~action:"SetTypeConfiguration"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:set_type_configuration_output_of_xml ~error_deserializer

  let request context (request : set_type_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_type_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetTypeDefaultVersion = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_type_default_version_input) -> [])
      ~input_serializer:(fun (request : set_type_default_version_input) ->
        set_type_default_version_input_to_query [] request)
      ~action:"SetTypeDefaultVersion"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:set_type_default_version_output_of_xml ~error_deserializer

  let request context (request : set_type_default_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_type_default_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module SignalResource = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : signal_resource_input) -> [])
      ~input_serializer:(fun (request : signal_resource_input) ->
        signal_resource_input_to_query [] request)
      ~action:"SignalResource" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : signal_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : signal_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartResourceScan = struct
  let error_to_string = function
    | `ResourceScanInProgressException _ ->
        "com.amazonaws.cloudformation#ResourceScanInProgressException"
    | `ResourceScanLimitExceededException _ ->
        "com.amazonaws.cloudformation#ResourceScanLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceScanInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_in_progress_exception_of_xml
        with
        | Ok s -> `ResourceScanInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceScanLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_scan_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ResourceScanLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_resource_scan_input) -> [])
      ~input_serializer:(fun (request : start_resource_scan_input) ->
        start_resource_scan_input_to_query [] request)
      ~action:"StartResourceScan"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:start_resource_scan_output_of_xml ~error_deserializer

  let request context (request : start_resource_scan_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_resource_scan_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopStackSetOperation = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationNotFoundException _ -> "com.amazonaws.cloudformation#OperationNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_found_exception_of_xml
        with
        | Ok s -> `OperationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : stop_stack_set_operation_input) -> [])
      ~input_serializer:(fun (request : stop_stack_set_operation_input) ->
        stop_stack_set_operation_input_to_query [] request)
      ~action:"StopStackSetOperation"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:stop_stack_set_operation_output_of_xml ~error_deserializer

  let request context (request : stop_stack_set_operation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_stack_set_operation_input) =
    Smaws_Lib.Direct.call context operation request
end

module TestType = struct
  let error_to_string = function
    | `CFNRegistryException _ -> "com.amazonaws.cloudformation#CFNRegistryException"
    | `TypeNotFoundException _ -> "com.amazonaws.cloudformation#TypeNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CFNRegistryException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cfn_registry_exception_of_xml
        with
        | Ok s -> `CFNRegistryException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TypeNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:type_not_found_exception_of_xml
        with
        | Ok s -> `TypeNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : test_type_input) -> [])
      ~input_serializer:(fun (request : test_type_input) -> test_type_input_to_query [] request)
      ~action:"TestType" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:test_type_output_of_xml ~error_deserializer

  let request context (request : test_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGeneratedTemplate = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.cloudformation#AlreadyExistsException"
    | `GeneratedTemplateNotFoundException _ ->
        "com.amazonaws.cloudformation#GeneratedTemplateNotFoundException"
    | `LimitExceededException _ -> "com.amazonaws.cloudformation#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:already_exists_exception_of_xml
        with
        | Ok s -> `AlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GeneratedTemplateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:generated_template_not_found_exception_of_xml
        with
        | Ok s -> `GeneratedTemplateNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_generated_template_input) -> [])
      ~input_serializer:(fun (request : update_generated_template_input) ->
        update_generated_template_input_to_query [] request)
      ~action:"UpdateGeneratedTemplate"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:update_generated_template_output_of_xml ~error_deserializer

  let request context (request : update_generated_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_generated_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStack = struct
  let error_to_string = function
    | `InsufficientCapabilitiesException _ ->
        "com.amazonaws.cloudformation#InsufficientCapabilitiesException"
    | `TokenAlreadyExistsException _ -> "com.amazonaws.cloudformation#TokenAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientCapabilitiesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_capabilities_exception_of_xml
        with
        | Ok s -> `InsufficientCapabilitiesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TokenAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:token_already_exists_exception_of_xml
        with
        | Ok s -> `TokenAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_stack_input) -> [])
      ~input_serializer:(fun (request : update_stack_input) ->
        update_stack_input_to_query [] request)
      ~action:"UpdateStack" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:update_stack_output_of_xml ~error_deserializer

  let request context (request : update_stack_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stack_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStackInstances = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationIdAlreadyExistsException _ ->
        "com.amazonaws.cloudformation#OperationIdAlreadyExistsException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackInstanceNotFoundException _ ->
        "com.amazonaws.cloudformation#StackInstanceNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | `StaleRequestException _ -> "com.amazonaws.cloudformation#StaleRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationIdAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_id_already_exists_exception_of_xml
        with
        | Ok s -> `OperationIdAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackInstanceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_instance_not_found_exception_of_xml
        with
        | Ok s -> `StackInstanceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_request_exception_of_xml
        with
        | Ok s -> `StaleRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_stack_instances_input) -> [])
      ~input_serializer:(fun (request : update_stack_instances_input) ->
        update_stack_instances_input_to_query [] request)
      ~action:"UpdateStackInstances"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:update_stack_instances_output_of_xml ~error_deserializer

  let request context (request : update_stack_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stack_instances_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStackSet = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudformation#InvalidOperationException"
    | `OperationIdAlreadyExistsException _ ->
        "com.amazonaws.cloudformation#OperationIdAlreadyExistsException"
    | `OperationInProgressException _ -> "com.amazonaws.cloudformation#OperationInProgressException"
    | `StackInstanceNotFoundException _ ->
        "com.amazonaws.cloudformation#StackInstanceNotFoundException"
    | `StackSetNotFoundException _ -> "com.amazonaws.cloudformation#StackSetNotFoundException"
    | `StaleRequestException _ -> "com.amazonaws.cloudformation#StaleRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOperationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_operation_exception_of_xml
        with
        | Ok s -> `InvalidOperationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationIdAlreadyExistsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_id_already_exists_exception_of_xml
        with
        | Ok s -> `OperationIdAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackInstanceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_instance_not_found_exception_of_xml
        with
        | Ok s -> `StackInstanceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StackSetNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stack_set_not_found_exception_of_xml
        with
        | Ok s -> `StackSetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StaleRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:stale_request_exception_of_xml
        with
        | Ok s -> `StaleRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_stack_set_input) -> [])
      ~input_serializer:(fun (request : update_stack_set_input) ->
        update_stack_set_input_to_query [] request)
      ~action:"UpdateStackSet" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:update_stack_set_output_of_xml ~error_deserializer

  let request context (request : update_stack_set_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stack_set_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTerminationProtection = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_termination_protection_input) -> [])
      ~input_serializer:(fun (request : update_termination_protection_input) ->
        update_termination_protection_input_to_query [] request)
      ~action:"UpdateTerminationProtection"
      ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/" ~service
      ~output_deserializer:update_termination_protection_output_of_xml ~error_deserializer

  let request context (request : update_termination_protection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_termination_protection_input) =
    Smaws_Lib.Direct.call context operation request
end

module ValidateTemplate = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : validate_template_input) -> [])
      ~input_serializer:(fun (request : validate_template_input) ->
        validate_template_input_to_query [] request)
      ~action:"ValidateTemplate" ~xmlNamespace:"http://cloudformation.amazonaws.com/doc/2010-05-15/"
      ~service ~output_deserializer:validate_template_output_of_xml ~error_deserializer

  let request context (request : validate_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_change_set_output (x : describe_change_set_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DeploymentConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_config v)
            x.deployment_config );
        ( "DeploymentMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_mode v)
            x.deployment_mode );
        ( "ImportExistingResources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.import_existing_resources );
        ( "OnStackFailure",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_on_stack_failure v)
            x.on_stack_failure );
        ( "RootChangeSetId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.root_change_set_id );
        ( "ParentChangeSetId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parent_change_set_id );
        ( "IncludeNestedStacks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.include_nested_stacks );
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ("Changes", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_changes v) x.changes);
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ( "Capabilities",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_capabilities v) x.capabilities );
        ( "RollbackConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_rollback_configuration v)
            x.rollback_configuration );
        ( "NotificationARNs",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_notification_ar_ns v)
            x.notification_ar_ns );
        ( "StackDriftStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stack_drift_status v)
            x.stack_drift_status );
        ( "StatusReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_reason
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_change_set_status v) x.status );
        ( "ExecutionStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_execution_status v)
            x.execution_status );
        ( "CreationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_time );
        ( "Parameters",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_parameters v) x.parameters );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "StackName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stack_name );
        ( "StackId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stack_id );
        ( "ChangeSetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.change_set_id
        );
        ( "ChangeSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.change_set_name );
      ]

  and jmespath_of_deployment_config (x : deployment_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DisableRollback",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.disable_rollback
        );
        ( "Mode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployment_config_mode v) x.mode
        );
      ]

  and jmespath_of_deployment_config_mode (x : deployment_config_mode) =
    Smaws_Lib.Jmespath.String
      (match x with EXPRESS -> "EXPRESS" | STANDARD -> "STANDARD" | Unknown_value v -> v)

  and jmespath_of_deployment_mode (x : deployment_mode) =
    Smaws_Lib.Jmespath.String (match x with REVERT_DRIFT -> "REVERT_DRIFT" | Unknown_value v -> v)

  and jmespath_of_on_stack_failure (x : on_stack_failure) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETE -> "DELETE"
      | ROLLBACK -> "ROLLBACK"
      | DO_NOTHING -> "DO_NOTHING"
      | Unknown_value v -> v)

  and jmespath_of_changes (x : changes) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_change v) x)

  and jmespath_of_change (x : change) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ResourceChange",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_change v)
            x.resource_change );
        ( "HookInvocationCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.hook_invocation_count );
        ("Type", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_change_type v) x.type_);
      ]

  and jmespath_of_resource_change (x : resource_change) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PreviousDeploymentContext",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.previous_deployment_context );
        ( "AfterContext",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.after_context
        );
        ( "BeforeContext",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.before_context
        );
        ( "ModuleInfo",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_module_info v) x.module_info );
        ( "ChangeSetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.change_set_id
        );
        ( "Details",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_change_details v)
            x.details );
        ( "ResourceDriftIgnoredAttributes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_drift_ignored_attributes v)
            x.resource_drift_ignored_attributes );
        ( "ResourceDriftStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stack_resource_drift_status v)
            x.resource_drift_status );
        ("Scope", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_scope v) x.scope);
        ( "Replacement",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_replacement v) x.replacement );
        ( "ResourceType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_type
        );
        ( "PhysicalResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.physical_resource_id );
        ( "LogicalResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.logical_resource_id );
        ( "Action",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_change_action v) x.action );
        ( "PolicyAction",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_policy_action v) x.policy_action
        );
      ]

  and jmespath_of_module_info (x : module_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogicalIdHierarchy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.logical_id_hierarchy );
        ( "TypeHierarchy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_hierarchy
        );
      ]

  and jmespath_of_resource_change_details (x : resource_change_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_change_detail v) x)

  and jmespath_of_resource_change_detail (x : resource_change_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CausingEntity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.causing_entity
        );
        ( "ChangeSource",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_change_source v) x.change_source
        );
        ( "Evaluation",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_evaluation_type v) x.evaluation
        );
        ( "Target",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_target_definition v)
            x.target );
      ]

  and jmespath_of_change_source (x : change_source) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NoModification -> "NoModification"
      | Automatic -> "Automatic"
      | DirectModification -> "DirectModification"
      | ResourceAttribute -> "ResourceAttribute"
      | ParameterReference -> "ParameterReference"
      | ResourceReference -> "ResourceReference"
      | Unknown_value v -> v)

  and jmespath_of_evaluation_type (x : evaluation_type) =
    Smaws_Lib.Jmespath.String
      (match x with Dynamic -> "Dynamic" | Static -> "Static" | Unknown_value v -> v)

  and jmespath_of_resource_target_definition (x : resource_target_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AttributeChangeType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_attribute_change_type v)
            x.attribute_change_type );
        ( "Drift",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_live_resource_drift v) x.drift );
        ( "AfterValueFrom",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_after_value_from v)
            x.after_value_from );
        ( "BeforeValueFrom",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_before_value_from v)
            x.before_value_from );
        ( "AfterValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.after_value );
        ( "BeforeValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.before_value
        );
        ("Path", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.path);
        ( "RequiresRecreation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_requires_recreation v)
            x.requires_recreation );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "Attribute",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_attribute v) x.attribute
        );
      ]

  and jmespath_of_attribute_change_type (x : attribute_change_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SyncWithActual -> "SyncWithActual"
      | Modify -> "Modify"
      | Remove -> "Remove"
      | Add -> "Add"
      | Unknown_value v -> v)

  and jmespath_of_live_resource_drift (x : live_resource_drift) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DriftDetectionTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.drift_detection_timestamp );
        ( "ActualValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.actual_value
        );
        ( "PreviousValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.previous_value
        );
      ]

  and jmespath_of_after_value_from (x : after_value_from) =
    Smaws_Lib.Jmespath.String (match x with TEMPLATE -> "TEMPLATE" | Unknown_value v -> v)

  and jmespath_of_before_value_from (x : before_value_from) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ACTUAL_STATE -> "ACTUAL_STATE"
      | PREVIOUS_DEPLOYMENT_STATE -> "PREVIOUS_DEPLOYMENT_STATE"
      | Unknown_value v -> v)

  and jmespath_of_requires_recreation (x : requires_recreation) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Always -> "Always"
      | Conditionally -> "Conditionally"
      | Never -> "Never"
      | Unknown_value v -> v)

  and jmespath_of_resource_attribute (x : resource_attribute) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Tags -> "Tags"
      | UpdateReplacePolicy -> "UpdateReplacePolicy"
      | DeletionPolicy -> "DeletionPolicy"
      | UpdatePolicy -> "UpdatePolicy"
      | CreationPolicy -> "CreationPolicy"
      | Metadata -> "Metadata"
      | Properties -> "Properties"
      | Unknown_value v -> v)

  and jmespath_of_resource_drift_ignored_attributes (x : resource_drift_ignored_attributes) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_drift_ignored_attribute v) x)

  and jmespath_of_resource_drift_ignored_attribute (x : resource_drift_ignored_attribute) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_drift_ignored_reason v) x.reason
        );
        ("Path", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.path);
      ]

  and jmespath_of_drift_ignored_reason (x : drift_ignored_reason) =
    Smaws_Lib.Jmespath.String
      (match x with
      | WRITE_ONLY_PROPERTY -> "WRITE_ONLY_PROPERTY"
      | MANAGED_BY_AWS -> "MANAGED_BY_AWS"
      | Unknown_value v -> v)

  and jmespath_of_stack_resource_drift_status (x : stack_resource_drift_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNSUPPORTED -> "UNSUPPORTED"
      | UNKNOWN -> "UNKNOWN"
      | NOT_CHECKED -> "NOT_CHECKED"
      | DELETED -> "DELETED"
      | MODIFIED -> "MODIFIED"
      | IN_SYNC -> "IN_SYNC"
      | Unknown_value v -> v)

  and jmespath_of_scope (x : scope) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_attribute v) x)

  and jmespath_of_replacement (x : replacement) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Conditional -> "Conditional"
      | False -> "False"
      | True -> "True"
      | Unknown_value v -> v)

  and jmespath_of_change_action (x : change_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SyncWithActual -> "SyncWithActual"
      | Dynamic -> "Dynamic"
      | Import -> "Import"
      | Remove -> "Remove"
      | Modify -> "Modify"
      | Add -> "Add"
      | Unknown_value v -> v)

  and jmespath_of_policy_action (x : policy_action) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ReplaceAndSnapshot -> "ReplaceAndSnapshot"
      | ReplaceAndRetain -> "ReplaceAndRetain"
      | ReplaceAndDelete -> "ReplaceAndDelete"
      | Snapshot -> "Snapshot"
      | Retain -> "Retain"
      | Delete -> "Delete"
      | Unknown_value v -> v)

  and jmespath_of_change_type (x : change_type) =
    Smaws_Lib.Jmespath.String (match x with Resource -> "Resource" | Unknown_value v -> v)

  and jmespath_of_tags (x : tags) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [ ("Value", Smaws_Lib.Jmespath.String x.value); ("Key", Smaws_Lib.Jmespath.String x.key) ]

  and jmespath_of_capabilities (x : capabilities) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_capability v) x)

  and jmespath_of_capability (x : capability) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CAPABILITY_AUTO_EXPAND -> "CAPABILITY_AUTO_EXPAND"
      | CAPABILITY_NAMED_IAM -> "CAPABILITY_NAMED_IAM"
      | CAPABILITY_IAM -> "CAPABILITY_IAM"
      | Unknown_value v -> v)

  and jmespath_of_rollback_configuration (x : rollback_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MonitoringTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.monitoring_time_in_minutes );
        ( "RollbackTriggers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_rollback_triggers v)
            x.rollback_triggers );
      ]

  and jmespath_of_rollback_triggers (x : rollback_triggers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_rollback_trigger v) x)

  and jmespath_of_rollback_trigger (x : rollback_trigger) =
    Smaws_Lib.Jmespath.Object
      [ ("Type", Smaws_Lib.Jmespath.String x.type_); ("Arn", Smaws_Lib.Jmespath.String x.arn) ]

  and jmespath_of_notification_ar_ns (x : notification_ar_ns) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_stack_drift_status (x : stack_drift_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NOT_CHECKED -> "NOT_CHECKED"
      | UNKNOWN -> "UNKNOWN"
      | IN_SYNC -> "IN_SYNC"
      | DRIFTED -> "DRIFTED"
      | Unknown_value v -> v)

  and jmespath_of_change_set_status (x : change_set_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETE_COMPLETE -> "DELETE_COMPLETE"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | DELETE_PENDING -> "DELETE_PENDING"
      | CREATE_COMPLETE -> "CREATE_COMPLETE"
      | CREATE_IN_PROGRESS -> "CREATE_IN_PROGRESS"
      | CREATE_PENDING -> "CREATE_PENDING"
      | Unknown_value v -> v)

  and jmespath_of_execution_status (x : execution_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | OBSOLETE -> "OBSOLETE"
      | EXECUTE_FAILED -> "EXECUTE_FAILED"
      | EXECUTE_COMPLETE -> "EXECUTE_COMPLETE"
      | EXECUTE_IN_PROGRESS -> "EXECUTE_IN_PROGRESS"
      | AVAILABLE -> "AVAILABLE"
      | UNAVAILABLE -> "UNAVAILABLE"
      | Unknown_value v -> v)

  and jmespath_of_parameters (x : parameters) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_parameter v) x)

  and jmespath_of_parameter (x : parameter) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ResolvedValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resolved_value
        );
        ( "UsePreviousValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.use_previous_value );
        ( "ParameterValue",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parameter_value );
        ( "ParameterKey",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.parameter_key
        );
      ]

  and jmespath_of_describe_stack_refactor_output (x : describe_stack_refactor_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StatusReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_reason
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_stack_refactor_status v) x.status
        );
        ( "ExecutionStatusReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_status_reason );
        ( "ExecutionStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stack_refactor_execution_status v)
            x.execution_status );
        ( "StackIds",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_stack_ids v) x.stack_ids );
        ( "StackRefactorId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.stack_refactor_id );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
      ]

  and jmespath_of_stack_refactor_status (x : stack_refactor_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETE_COMPLETE -> "DELETE_COMPLETE"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | CREATE_FAILED -> "CREATE_FAILED"
      | CREATE_COMPLETE -> "CREATE_COMPLETE"
      | CREATE_IN_PROGRESS -> "CREATE_IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_stack_refactor_execution_status (x : stack_refactor_execution_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ROLLBACK_FAILED -> "ROLLBACK_FAILED"
      | ROLLBACK_COMPLETE -> "ROLLBACK_COMPLETE"
      | ROLLBACK_IN_PROGRESS -> "ROLLBACK_IN_PROGRESS"
      | EXECUTE_FAILED -> "EXECUTE_FAILED"
      | EXECUTE_COMPLETE -> "EXECUTE_COMPLETE"
      | EXECUTE_IN_PROGRESS -> "EXECUTE_IN_PROGRESS"
      | OBSOLETE -> "OBSOLETE"
      | AVAILABLE -> "AVAILABLE"
      | UNAVAILABLE -> "UNAVAILABLE"
      | Unknown_value v -> v)

  and jmespath_of_stack_ids (x : stack_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_describe_stacks_output (x : describe_stacks_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ("Stacks", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_stacks v) x.stacks);
      ]

  and jmespath_of_stacks (x : stacks) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_stack v) x)

  and jmespath_of_stack (x : stack) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LastOperations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_last_operations v)
            x.last_operations );
        ( "DetailedStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_detailed_status v)
            x.detailed_status );
        ( "DeletionMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deletion_mode v) x.deletion_mode
        );
        ( "RetainExceptOnCreate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.retain_except_on_create );
        ( "DriftInformation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stack_drift_information v)
            x.drift_information );
        ( "RootId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.root_id );
        ( "ParentId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.parent_id );
        ( "EnableTerminationProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_termination_protection );
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ( "RoleARN",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_ar_n );
        ("Outputs", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_outputs v) x.outputs);
        ( "Capabilities",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_capabilities v) x.capabilities );
        ( "TimeoutInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_in_minutes );
        ( "NotificationARNs",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_notification_ar_ns v)
            x.notification_ar_ns );
        ( "DeploymentConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_config v)
            x.deployment_config );
        ( "DisableRollback",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.disable_rollback
        );
        ( "StackStatusReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.stack_status_reason );
        ("StackStatus", jmespath_of_stack_status x.stack_status);
        ( "RollbackConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_rollback_configuration v)
            x.rollback_configuration );
        ( "LastUpdatedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_time );
        ( "DeletionTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.deletion_time );
        ("CreationTime", Smaws_Lib.Waiter.Convert.of_timestamp x.creation_time);
        ( "Parameters",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_parameters v) x.parameters );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "ChangeSetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.change_set_id
        );
        ("StackName", Smaws_Lib.Jmespath.String x.stack_name);
        ( "StackId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stack_id );
      ]

  and jmespath_of_last_operations (x : last_operations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_operation_entry v) x)

  and jmespath_of_operation_entry (x : operation_entry) =
    Smaws_Lib.Jmespath.Object
      [
        ( "OperationId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.operation_id
        );
        ( "OperationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_operation_type v)
            x.operation_type );
      ]

  and jmespath_of_operation_type (x : operation_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CREATE_CHANGESET -> "CREATE_CHANGESET"
      | ROLLBACK -> "ROLLBACK"
      | CONTINUE_ROLLBACK -> "CONTINUE_ROLLBACK"
      | DELETE_STACK -> "DELETE_STACK"
      | UPDATE_STACK -> "UPDATE_STACK"
      | CREATE_STACK -> "CREATE_STACK"
      | Unknown_value v -> v)

  and jmespath_of_detailed_status (x : detailed_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | VALIDATION_FAILED -> "VALIDATION_FAILED"
      | CONFIGURATION_COMPLETE -> "CONFIGURATION_COMPLETE"
      | Unknown_value v -> v)

  and jmespath_of_deletion_mode (x : deletion_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FORCE_DELETE_STACK -> "FORCE_DELETE_STACK"
      | STANDARD -> "STANDARD"
      | Unknown_value v -> v)

  and jmespath_of_stack_drift_information (x : stack_drift_information) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LastCheckTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_check_timestamp );
        ("StackDriftStatus", jmespath_of_stack_drift_status x.stack_drift_status);
      ]

  and jmespath_of_outputs (x : outputs) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_output v) x)

  and jmespath_of_output (x : output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ExportName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.export_name );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "OutputValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.output_value
        );
        ( "OutputKey",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.output_key );
      ]

  and jmespath_of_stack_status (x : stack_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | IMPORT_ROLLBACK_COMPLETE -> "IMPORT_ROLLBACK_COMPLETE"
      | IMPORT_ROLLBACK_FAILED -> "IMPORT_ROLLBACK_FAILED"
      | IMPORT_ROLLBACK_IN_PROGRESS -> "IMPORT_ROLLBACK_IN_PROGRESS"
      | IMPORT_COMPLETE -> "IMPORT_COMPLETE"
      | IMPORT_IN_PROGRESS -> "IMPORT_IN_PROGRESS"
      | REVIEW_IN_PROGRESS -> "REVIEW_IN_PROGRESS"
      | UPDATE_ROLLBACK_COMPLETE -> "UPDATE_ROLLBACK_COMPLETE"
      | UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS ->
          "UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS"
      | UPDATE_ROLLBACK_FAILED -> "UPDATE_ROLLBACK_FAILED"
      | UPDATE_ROLLBACK_IN_PROGRESS -> "UPDATE_ROLLBACK_IN_PROGRESS"
      | UPDATE_FAILED -> "UPDATE_FAILED"
      | UPDATE_COMPLETE -> "UPDATE_COMPLETE"
      | UPDATE_COMPLETE_CLEANUP_IN_PROGRESS -> "UPDATE_COMPLETE_CLEANUP_IN_PROGRESS"
      | UPDATE_IN_PROGRESS -> "UPDATE_IN_PROGRESS"
      | DELETE_COMPLETE -> "DELETE_COMPLETE"
      | DELETE_FAILED -> "DELETE_FAILED"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | ROLLBACK_COMPLETE -> "ROLLBACK_COMPLETE"
      | ROLLBACK_FAILED -> "ROLLBACK_FAILED"
      | ROLLBACK_IN_PROGRESS -> "ROLLBACK_IN_PROGRESS"
      | CREATE_COMPLETE -> "CREATE_COMPLETE"
      | CREATE_FAILED -> "CREATE_FAILED"
      | CREATE_IN_PROGRESS -> "CREATE_IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_describe_type_registration_output (x : describe_type_registration_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TypeVersionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.type_version_arn );
        ( "TypeArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_arn );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "ProgressStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_registration_status v)
            x.progress_status );
      ]

  and jmespath_of_registration_status (x : registration_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | COMPLETE -> "COMPLETE"
      | Unknown_value v -> v)

  let change_set_create_complete =
    {
      Smaws_Lib.Waiter.name = "ChangeSetCreateComplete";
      operation = DescribeChangeSet.operation;
      to_jmespath = jmespath_of_describe_change_set_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "CREATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_change_set_create_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait change_set_create_complete input

  let stack_refactor_create_complete =
    {
      Smaws_Lib.Waiter.name = "StackRefactorCreateComplete";
      operation = DescribeStackRefactor.operation;
      to_jmespath = jmespath_of_describe_stack_refactor_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "CREATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Status";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_stack_refactor_create_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_refactor_create_complete input

  let stack_refactor_execute_complete =
    {
      Smaws_Lib.Waiter.name = "StackRefactorExecuteComplete";
      operation = DescribeStackRefactor.operation;
      to_jmespath = jmespath_of_describe_stack_refactor_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExecutionStatus";
                  expected = "EXECUTE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExecutionStatus";
                  expected = "EXECUTE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExecutionStatus";
                  expected = "ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_stack_refactor_execute_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_refactor_execute_complete input

  let stack_create_complete =
    {
      Smaws_Lib.Waiter.name = "StackCreateComplete";
      operation = DescribeStacks.operation;
      to_jmespath = jmespath_of_describe_stacks_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "CREATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_COMPLETE_CLEANUP_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_FAILED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "DELETE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_stack_create_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_create_complete input

  let stack_delete_complete =
    {
      Smaws_Lib.Waiter.name = "StackDeleteComplete";
      operation = DescribeStacks.operation;
      to_jmespath = jmespath_of_describe_stacks_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "DELETE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_stack_delete_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_delete_complete input

  let stack_exists =
    {
      Smaws_Lib.Waiter.name = "StackExists";
      operation = DescribeStacks.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_stack_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_exists input

  let stack_import_complete =
    {
      Smaws_Lib.Waiter.name = "StackImportComplete";
      operation = DescribeStacks.operation;
      to_jmespath = jmespath_of_describe_stacks_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "IMPORT_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "IMPORT_ROLLBACK_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "IMPORT_ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "IMPORT_ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_stack_import_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_import_complete input

  let stack_rollback_complete =
    {
      Smaws_Lib.Waiter.name = "StackRollbackComplete";
      operation = DescribeStacks.operation;
      to_jmespath = jmespath_of_describe_stacks_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "DELETE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_stack_rollback_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_rollback_complete input

  let stack_update_complete =
    {
      Smaws_Lib.Waiter.name = "StackUpdateComplete";
      operation = DescribeStacks.operation;
      to_jmespath = jmespath_of_describe_stacks_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_COMPLETE";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Stacks[].StackStatus";
                  expected = "UPDATE_ROLLBACK_COMPLETE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher = Smaws_Lib.Waiter.Error_type "ValidationError";
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_stack_update_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stack_update_complete input

  let type_registration_complete =
    {
      Smaws_Lib.Waiter.name = "TypeRegistrationComplete";
      operation = DescribeTypeRegistration.operation;
      to_jmespath = jmespath_of_describe_type_registration_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProgressStatus";
                  expected = "COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProgressStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_type_registration_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait type_registration_complete input
end
