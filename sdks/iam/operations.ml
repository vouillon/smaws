open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AcceptDelegationRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : accept_delegation_request_request) -> [])
      ~input_serializer:(fun (request : accept_delegation_request_request) ->
        accept_delegation_request_request_to_query [] request)
      ~action:"AcceptDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : accept_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddClientIDToOpenIDConnectProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_client_id_to_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : add_client_id_to_open_id_connect_provider_request) ->
        add_client_id_to_open_id_connect_provider_request_to_query [] request)
      ~action:"AddClientIDToOpenIDConnectProvider"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : add_client_id_to_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_client_id_to_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddRoleToInstanceProfile = struct
  let error_to_string = function
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_role_to_instance_profile_request) -> [])
      ~input_serializer:(fun (request : add_role_to_instance_profile_request) ->
        add_role_to_instance_profile_request_to_query [] request)
      ~action:"AddRoleToInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : add_role_to_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_role_to_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddUserToGroup = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_user_to_group_request) -> [])
      ~input_serializer:(fun (request : add_user_to_group_request) ->
        add_user_to_group_request_to_query [] request)
      ~action:"AddUserToGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : add_user_to_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_user_to_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateDelegationRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : associate_delegation_request_request) -> [])
      ~input_serializer:(fun (request : associate_delegation_request_request) ->
        associate_delegation_request_request_to_query [] request)
      ~action:"AssociateDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : associate_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachGroupPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyNotAttachableException _ -> "com.amazonaws.iam#PolicyNotAttachableException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyNotAttachable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_not_attachable_exception_of_xml
        with
        | Ok s -> `PolicyNotAttachableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_group_policy_request) -> [])
      ~input_serializer:(fun (request : attach_group_policy_request) ->
        attach_group_policy_request_to_query [] request)
      ~action:"AttachGroupPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : attach_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachRolePolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyNotAttachableException _ -> "com.amazonaws.iam#PolicyNotAttachableException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyNotAttachable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_not_attachable_exception_of_xml
        with
        | Ok s -> `PolicyNotAttachableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_role_policy_request) -> [])
      ~input_serializer:(fun (request : attach_role_policy_request) ->
        attach_role_policy_request_to_query [] request)
      ~action:"AttachRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : attach_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachUserPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyNotAttachableException _ -> "com.amazonaws.iam#PolicyNotAttachableException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyNotAttachable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_not_attachable_exception_of_xml
        with
        | Ok s -> `PolicyNotAttachableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : attach_user_policy_request) -> [])
      ~input_serializer:(fun (request : attach_user_policy_request) ->
        attach_user_policy_request_to_query [] request)
      ~action:"AttachUserPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : attach_user_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_user_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ChangePassword = struct
  let error_to_string = function
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `InvalidUserTypeException _ -> "com.amazonaws.iam#InvalidUserTypeException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PasswordPolicyViolationException _ -> "com.amazonaws.iam#PasswordPolicyViolationException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserType" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_type_exception_of_xml
        with
        | Ok s -> `InvalidUserTypeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PasswordPolicyViolation" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:password_policy_violation_exception_of_xml
        with
        | Ok s -> `PasswordPolicyViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : change_password_request) -> [])
      ~input_serializer:(fun (request : change_password_request) ->
        change_password_request_to_query [] request)
      ~action:"ChangePassword" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : change_password_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : change_password_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccessKey = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_access_key_request) -> [])
      ~input_serializer:(fun (request : create_access_key_request) ->
        create_access_key_request_to_query [] request)
      ~action:"CreateAccessKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_access_key_response_of_xml ~error_deserializer

  let request context (request : create_access_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_access_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccountAlias = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_account_alias_request) -> [])
      ~input_serializer:(fun (request : create_account_alias_request) ->
        create_account_alias_request_to_query [] request)
      ~action:"CreateAccountAlias" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : create_account_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_account_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDelegationRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_delegation_request_request) -> [])
      ~input_serializer:(fun (request : create_delegation_request_request) ->
        create_delegation_request_request_to_query [] request)
      ~action:"CreateDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_delegation_request_response_of_xml ~error_deserializer

  let request context (request : create_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGroup = struct
  let error_to_string = function
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_group_request) -> [])
      ~input_serializer:(fun (request : create_group_request) ->
        create_group_request_to_query [] request)
      ~action:"CreateGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_group_response_of_xml ~error_deserializer

  let request context (request : create_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceProfile = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_instance_profile_request) -> [])
      ~input_serializer:(fun (request : create_instance_profile_request) ->
        create_instance_profile_request_to_query [] request)
      ~action:"CreateInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_instance_profile_response_of_xml ~error_deserializer

  let request context (request : create_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLoginProfile = struct
  let error_to_string = function
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PasswordPolicyViolationException _ -> "com.amazonaws.iam#PasswordPolicyViolationException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PasswordPolicyViolation" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:password_policy_violation_exception_of_xml
        with
        | Ok s -> `PasswordPolicyViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_login_profile_request) -> [])
      ~input_serializer:(fun (request : create_login_profile_request) ->
        create_login_profile_request_to_query [] request)
      ~action:"CreateLoginProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_login_profile_response_of_xml ~error_deserializer

  let request context (request : create_login_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_login_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOpenIDConnectProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `OpenIdIdpCommunicationErrorException _ ->
        "com.amazonaws.iam#OpenIdIdpCommunicationErrorException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OpenIdIdpCommunicationError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:open_id_idp_communication_error_exception_of_xml
        with
        | Ok s -> `OpenIdIdpCommunicationErrorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : create_open_id_connect_provider_request) ->
        create_open_id_connect_provider_request_to_query [] request)
      ~action:"CreateOpenIDConnectProvider"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_open_id_connect_provider_response_of_xml ~error_deserializer

  let request context (request : create_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicy = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_policy_request) -> [])
      ~input_serializer:(fun (request : create_policy_request) ->
        create_policy_request_to_query [] request)
      ~action:"CreatePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_policy_response_of_xml ~error_deserializer

  let request context (request : create_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicyVersion = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_policy_version_request) -> [])
      ~input_serializer:(fun (request : create_policy_version_request) ->
        create_policy_version_request_to_query [] request)
      ~action:"CreatePolicyVersion" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_policy_version_response_of_xml ~error_deserializer

  let request context (request : create_policy_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRole = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_role_request) -> [])
      ~input_serializer:(fun (request : create_role_request) ->
        create_role_request_to_query [] request)
      ~action:"CreateRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_role_response_of_xml ~error_deserializer

  let request context (request : create_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSAMLProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_saml_provider_request) -> [])
      ~input_serializer:(fun (request : create_saml_provider_request) ->
        create_saml_provider_request_to_query [] request)
      ~action:"CreateSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_saml_provider_response_of_xml ~error_deserializer

  let request context (request : create_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceLinkedRole = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_service_linked_role_request) -> [])
      ~input_serializer:(fun (request : create_service_linked_role_request) ->
        create_service_linked_role_request_to_query [] request)
      ~action:"CreateServiceLinkedRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_service_linked_role_response_of_xml ~error_deserializer

  let request context (request : create_service_linked_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_linked_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServiceSpecificCredential = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceNotSupportedException _ -> "com.amazonaws.iam#ServiceNotSupportedException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotSupportedService" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_not_supported_exception_of_xml
        with
        | Ok s -> `ServiceNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_service_specific_credential_request) -> [])
      ~input_serializer:(fun (request : create_service_specific_credential_request) ->
        create_service_specific_credential_request_to_query [] request)
      ~action:"CreateServiceSpecificCredential"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_service_specific_credential_response_of_xml ~error_deserializer

  let request context (request : create_service_specific_credential_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_specific_credential_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        create_user_request_to_query [] request)
      ~action:"CreateUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:create_user_response_of_xml ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVirtualMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_virtual_mfa_device_request) -> [])
      ~input_serializer:(fun (request : create_virtual_mfa_device_request) ->
        create_virtual_mfa_device_request_to_query [] request)
      ~action:"CreateVirtualMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:create_virtual_mfa_device_response_of_xml ~error_deserializer

  let request context (request : create_virtual_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_virtual_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivateMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deactivate_mfa_device_request) -> [])
      ~input_serializer:(fun (request : deactivate_mfa_device_request) ->
        deactivate_mfa_device_request_to_query [] request)
      ~action:"DeactivateMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : deactivate_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccessKey = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_access_key_request) -> [])
      ~input_serializer:(fun (request : delete_access_key_request) ->
        delete_access_key_request_to_query [] request)
      ~action:"DeleteAccessKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_access_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_access_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountAlias = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_account_alias_request) -> [])
      ~input_serializer:(fun (request : delete_account_alias_request) ->
        delete_account_alias_request_to_query [] request)
      ~action:"DeleteAccountAlias" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_account_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountPasswordPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DeleteAccountPasswordPolicy"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroup = struct
  let error_to_string = function
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_group_request) -> [])
      ~input_serializer:(fun (request : delete_group_request) ->
        delete_group_request_to_query [] request)
      ~action:"DeleteGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroupPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_group_policy_request) -> [])
      ~input_serializer:(fun (request : delete_group_policy_request) ->
        delete_group_policy_request_to_query [] request)
      ~action:"DeleteGroupPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceProfile = struct
  let error_to_string = function
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_instance_profile_request) -> [])
      ~input_serializer:(fun (request : delete_instance_profile_request) ->
        delete_instance_profile_request_to_query [] request)
      ~action:"DeleteInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLoginProfile = struct
  let error_to_string = function
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_login_profile_request) -> [])
      ~input_serializer:(fun (request : delete_login_profile_request) ->
        delete_login_profile_request_to_query [] request)
      ~action:"DeleteLoginProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_login_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_login_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOpenIDConnectProvider = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : delete_open_id_connect_provider_request) ->
        delete_open_id_connect_provider_request_to_query [] request)
      ~action:"DeleteOpenIDConnectProvider"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_policy_request) -> [])
      ~input_serializer:(fun (request : delete_policy_request) ->
        delete_policy_request_to_query [] request)
      ~action:"DeletePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicyVersion = struct
  let error_to_string = function
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_policy_version_request) -> [])
      ~input_serializer:(fun (request : delete_policy_version_request) ->
        delete_policy_version_request_to_query [] request)
      ~action:"DeletePolicyVersion" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_policy_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRole = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_role_request) -> [])
      ~input_serializer:(fun (request : delete_role_request) ->
        delete_role_request_to_query [] request)
      ~action:"DeleteRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRolePermissionsBoundary = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_role_permissions_boundary_request) -> [])
      ~input_serializer:(fun (request : delete_role_permissions_boundary_request) ->
        delete_role_permissions_boundary_request_to_query [] request)
      ~action:"DeleteRolePermissionsBoundary"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_role_permissions_boundary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_role_permissions_boundary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRolePolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_role_policy_request) -> [])
      ~input_serializer:(fun (request : delete_role_policy_request) ->
        delete_role_policy_request_to_query [] request)
      ~action:"DeleteRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSAMLProvider = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_saml_provider_request) -> [])
      ~input_serializer:(fun (request : delete_saml_provider_request) ->
        delete_saml_provider_request_to_query [] request)
      ~action:"DeleteSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSSHPublicKey = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : delete_ssh_public_key_request) ->
        delete_ssh_public_key_request_to_query [] request)
      ~action:"DeleteSSHPublicKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServerCertificate = struct
  let error_to_string = function
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_server_certificate_request) -> [])
      ~input_serializer:(fun (request : delete_server_certificate_request) ->
        delete_server_certificate_request_to_query [] request)
      ~action:"DeleteServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceLinkedRole = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_service_linked_role_request) -> [])
      ~input_serializer:(fun (request : delete_service_linked_role_request) ->
        delete_service_linked_role_request_to_query [] request)
      ~action:"DeleteServiceLinkedRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:delete_service_linked_role_response_of_xml ~error_deserializer

  let request context (request : delete_service_linked_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_linked_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServiceSpecificCredential = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_service_specific_credential_request) -> [])
      ~input_serializer:(fun (request : delete_service_specific_credential_request) ->
        delete_service_specific_credential_request_to_query [] request)
      ~action:"DeleteServiceSpecificCredential"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_service_specific_credential_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_specific_credential_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSigningCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_signing_certificate_request) -> [])
      ~input_serializer:(fun (request : delete_signing_certificate_request) ->
        delete_signing_certificate_request_to_query [] request)
      ~action:"DeleteSigningCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_signing_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_signing_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        delete_user_request_to_query [] request)
      ~action:"DeleteUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPermissionsBoundary = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_user_permissions_boundary_request) -> [])
      ~input_serializer:(fun (request : delete_user_permissions_boundary_request) ->
        delete_user_permissions_boundary_request_to_query [] request)
      ~action:"DeleteUserPermissionsBoundary"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_user_permissions_boundary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_permissions_boundary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_user_policy_request) -> [])
      ~input_serializer:(fun (request : delete_user_policy_request) ->
        delete_user_policy_request_to_query [] request)
      ~action:"DeleteUserPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_user_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVirtualMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `DeleteConflictException _ -> "com.amazonaws.iam#DeleteConflictException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DeleteConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_conflict_exception_of_xml
        with
        | Ok s -> `DeleteConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_virtual_mfa_device_request) -> [])
      ~input_serializer:(fun (request : delete_virtual_mfa_device_request) ->
        delete_virtual_mfa_device_request_to_query [] request)
      ~action:"DeleteVirtualMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_virtual_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_virtual_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachGroupPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_group_policy_request) -> [])
      ~input_serializer:(fun (request : detach_group_policy_request) ->
        detach_group_policy_request_to_query [] request)
      ~action:"DetachGroupPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachRolePolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_role_policy_request) -> [])
      ~input_serializer:(fun (request : detach_role_policy_request) ->
        detach_role_policy_request_to_query [] request)
      ~action:"DetachRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachUserPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : detach_user_policy_request) -> [])
      ~input_serializer:(fun (request : detach_user_policy_request) ->
        detach_user_policy_request_to_query [] request)
      ~action:"DetachUserPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_user_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_user_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableOrganizationsRootCredentialsManagement = struct
  let error_to_string = function
    | `AccountNotManagementOrDelegatedAdministratorException _ ->
        "com.amazonaws.iam#AccountNotManagementOrDelegatedAdministratorException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.iam#OrganizationNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.iam#OrganizationNotInAllFeaturesModeException"
    | `ServiceAccessNotEnabledException _ -> "com.amazonaws.iam#ServiceAccessNotEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AccountNotManagementOrDelegatedAdministratorException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_not_management_or_delegated_administrator_exception_of_xml
        with
        | Ok s -> `AccountNotManagementOrDelegatedAdministratorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_found_exception_of_xml
        with
        | Ok s -> `OrganizationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotInAllFeaturesModeException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_in_all_features_mode_exception_of_xml
        with
        | Ok s -> `OrganizationNotInAllFeaturesModeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceAccessNotEnabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_access_not_enabled_exception_of_xml
        with
        | Ok s -> `ServiceAccessNotEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disable_organizations_root_credentials_management_request) -> [])
      ~input_serializer:(fun
          (request : disable_organizations_root_credentials_management_request) ->
        disable_organizations_root_credentials_management_request_to_query [] request)
      ~action:"DisableOrganizationsRootCredentialsManagement"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:disable_organizations_root_credentials_management_response_of_xml
      ~error_deserializer

  let request context (request : disable_organizations_root_credentials_management_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disable_organizations_root_credentials_management_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableOrganizationsRootSessions = struct
  let error_to_string = function
    | `AccountNotManagementOrDelegatedAdministratorException _ ->
        "com.amazonaws.iam#AccountNotManagementOrDelegatedAdministratorException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.iam#OrganizationNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.iam#OrganizationNotInAllFeaturesModeException"
    | `ServiceAccessNotEnabledException _ -> "com.amazonaws.iam#ServiceAccessNotEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AccountNotManagementOrDelegatedAdministratorException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_not_management_or_delegated_administrator_exception_of_xml
        with
        | Ok s -> `AccountNotManagementOrDelegatedAdministratorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_found_exception_of_xml
        with
        | Ok s -> `OrganizationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotInAllFeaturesModeException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_in_all_features_mode_exception_of_xml
        with
        | Ok s -> `OrganizationNotInAllFeaturesModeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceAccessNotEnabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_access_not_enabled_exception_of_xml
        with
        | Ok s -> `ServiceAccessNotEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disable_organizations_root_sessions_request) -> [])
      ~input_serializer:(fun (request : disable_organizations_root_sessions_request) ->
        disable_organizations_root_sessions_request_to_query [] request)
      ~action:"DisableOrganizationsRootSessions"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:disable_organizations_root_sessions_response_of_xml ~error_deserializer

  let request context (request : disable_organizations_root_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_organizations_root_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableOutboundWebIdentityFederation = struct
  let error_to_string = function
    | `FeatureDisabledException _ -> "com.amazonaws.iam#FeatureDisabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "FeatureDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:feature_disabled_exception_of_xml
        with
        | Ok s -> `FeatureDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DisableOutboundWebIdentityFederation"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EnableMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `InvalidAuthenticationCodeException _ ->
        "com.amazonaws.iam#InvalidAuthenticationCodeException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidAuthenticationCode" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_authentication_code_exception_of_xml
        with
        | Ok s -> `InvalidAuthenticationCodeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_mfa_device_request) -> [])
      ~input_serializer:(fun (request : enable_mfa_device_request) ->
        enable_mfa_device_request_to_query [] request)
      ~action:"EnableMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : enable_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableOrganizationsRootCredentialsManagement = struct
  let error_to_string = function
    | `AccountNotManagementOrDelegatedAdministratorException _ ->
        "com.amazonaws.iam#AccountNotManagementOrDelegatedAdministratorException"
    | `CallerIsNotManagementAccountException _ ->
        "com.amazonaws.iam#CallerIsNotManagementAccountException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.iam#OrganizationNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.iam#OrganizationNotInAllFeaturesModeException"
    | `ServiceAccessNotEnabledException _ -> "com.amazonaws.iam#ServiceAccessNotEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AccountNotManagementOrDelegatedAdministratorException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_not_management_or_delegated_administrator_exception_of_xml
        with
        | Ok s -> `AccountNotManagementOrDelegatedAdministratorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CallerIsNotManagementAccountException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:caller_is_not_management_account_exception_of_xml
        with
        | Ok s -> `CallerIsNotManagementAccountException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_found_exception_of_xml
        with
        | Ok s -> `OrganizationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotInAllFeaturesModeException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_in_all_features_mode_exception_of_xml
        with
        | Ok s -> `OrganizationNotInAllFeaturesModeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceAccessNotEnabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_access_not_enabled_exception_of_xml
        with
        | Ok s -> `ServiceAccessNotEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_organizations_root_credentials_management_request) -> [])
      ~input_serializer:(fun (request : enable_organizations_root_credentials_management_request) ->
        enable_organizations_root_credentials_management_request_to_query [] request)
      ~action:"EnableOrganizationsRootCredentialsManagement"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:enable_organizations_root_credentials_management_response_of_xml
      ~error_deserializer

  let request context (request : enable_organizations_root_credentials_management_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : enable_organizations_root_credentials_management_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableOrganizationsRootSessions = struct
  let error_to_string = function
    | `AccountNotManagementOrDelegatedAdministratorException _ ->
        "com.amazonaws.iam#AccountNotManagementOrDelegatedAdministratorException"
    | `CallerIsNotManagementAccountException _ ->
        "com.amazonaws.iam#CallerIsNotManagementAccountException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.iam#OrganizationNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.iam#OrganizationNotInAllFeaturesModeException"
    | `ServiceAccessNotEnabledException _ -> "com.amazonaws.iam#ServiceAccessNotEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AccountNotManagementOrDelegatedAdministratorException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_not_management_or_delegated_administrator_exception_of_xml
        with
        | Ok s -> `AccountNotManagementOrDelegatedAdministratorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CallerIsNotManagementAccountException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:caller_is_not_management_account_exception_of_xml
        with
        | Ok s -> `CallerIsNotManagementAccountException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_found_exception_of_xml
        with
        | Ok s -> `OrganizationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotInAllFeaturesModeException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_in_all_features_mode_exception_of_xml
        with
        | Ok s -> `OrganizationNotInAllFeaturesModeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceAccessNotEnabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_access_not_enabled_exception_of_xml
        with
        | Ok s -> `ServiceAccessNotEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_organizations_root_sessions_request) -> [])
      ~input_serializer:(fun (request : enable_organizations_root_sessions_request) ->
        enable_organizations_root_sessions_request_to_query [] request)
      ~action:"EnableOrganizationsRootSessions"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:enable_organizations_root_sessions_response_of_xml ~error_deserializer

  let request context (request : enable_organizations_root_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_organizations_root_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableOutboundWebIdentityFederation = struct
  let error_to_string = function
    | `FeatureEnabledException _ -> "com.amazonaws.iam#FeatureEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "FeatureEnabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:feature_enabled_exception_of_xml
        with
        | Ok s -> `FeatureEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"EnableOutboundWebIdentityFederation"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:enable_outbound_web_identity_federation_response_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateCredentialReport = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GenerateCredentialReport" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:generate_credential_report_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateOrganizationsAccessReport = struct
  let error_to_string = function
    | `ReportGenerationLimitExceededException _ ->
        "com.amazonaws.iam#ReportGenerationLimitExceededException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ReportGenerationLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:report_generation_limit_exceeded_exception_of_xml
        with
        | Ok s -> `ReportGenerationLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : generate_organizations_access_report_request) -> [])
      ~input_serializer:(fun (request : generate_organizations_access_report_request) ->
        generate_organizations_access_report_request_to_query [] request)
      ~action:"GenerateOrganizationsAccessReport"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:generate_organizations_access_report_response_of_xml ~error_deserializer

  let request context (request : generate_organizations_access_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_organizations_access_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateServiceLastAccessedDetails = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : generate_service_last_accessed_details_request) -> [])
      ~input_serializer:(fun (request : generate_service_last_accessed_details_request) ->
        generate_service_last_accessed_details_request_to_query [] request)
      ~action:"GenerateServiceLastAccessedDetails"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:generate_service_last_accessed_details_response_of_xml
      ~error_deserializer

  let request context (request : generate_service_last_accessed_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_service_last_accessed_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessKeyLastUsed = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_access_key_last_used_request) -> [])
      ~input_serializer:(fun (request : get_access_key_last_used_request) ->
        get_access_key_last_used_request_to_query [] request)
      ~action:"GetAccessKeyLastUsed" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_access_key_last_used_response_of_xml ~error_deserializer

  let request context (request : get_access_key_last_used_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_key_last_used_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountAuthorizationDetails = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_account_authorization_details_request) -> [])
      ~input_serializer:(fun (request : get_account_authorization_details_request) ->
        get_account_authorization_details_request_to_query [] request)
      ~action:"GetAccountAuthorizationDetails"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_account_authorization_details_response_of_xml ~error_deserializer

  let request context (request : get_account_authorization_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_authorization_details_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_account_authorization_details_request)
          (output : get_account_authorization_details_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : get_account_authorization_details_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetAccountPasswordPolicy = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetAccountPasswordPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_account_password_policy_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountSummary = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetAccountSummary" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_account_summary_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetContextKeysForCustomPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_context_keys_for_custom_policy_request) -> [])
      ~input_serializer:(fun (request : get_context_keys_for_custom_policy_request) ->
        get_context_keys_for_custom_policy_request_to_query [] request)
      ~action:"GetContextKeysForCustomPolicy"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_context_keys_for_policy_response_of_xml ~error_deserializer

  let request context (request : get_context_keys_for_custom_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_context_keys_for_custom_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContextKeysForPrincipalPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_context_keys_for_principal_policy_request) -> [])
      ~input_serializer:(fun (request : get_context_keys_for_principal_policy_request) ->
        get_context_keys_for_principal_policy_request_to_query [] request)
      ~action:"GetContextKeysForPrincipalPolicy"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_context_keys_for_policy_response_of_xml ~error_deserializer

  let request context (request : get_context_keys_for_principal_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_context_keys_for_principal_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCredentialReport = struct
  let error_to_string = function
    | `CredentialReportExpiredException _ -> "com.amazonaws.iam#CredentialReportExpiredException"
    | `CredentialReportNotPresentException _ ->
        "com.amazonaws.iam#CredentialReportNotPresentException"
    | `CredentialReportNotReadyException _ -> "com.amazonaws.iam#CredentialReportNotReadyException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ReportExpired" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:credential_report_expired_exception_of_xml
        with
        | Ok s -> `CredentialReportExpiredException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReportNotPresent" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:credential_report_not_present_exception_of_xml
        with
        | Ok s -> `CredentialReportNotPresentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReportInProgress" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:credential_report_not_ready_exception_of_xml
        with
        | Ok s -> `CredentialReportNotReadyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetCredentialReport" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_credential_report_response_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetDelegationRequest = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_delegation_request_request) -> [])
      ~input_serializer:(fun (request : get_delegation_request_request) ->
        get_delegation_request_request_to_query [] request)
      ~action:"GetDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_delegation_request_response_of_xml ~error_deserializer

  let request context (request : get_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGroup = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_group_request) -> [])
      ~input_serializer:(fun (request : get_group_request) -> get_group_request_to_query [] request)
      ~action:"GetGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_group_response_of_xml ~error_deserializer

  let request context (request : get_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_group_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_group_request) (output : get_group_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : get_group_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_group_response) =
    match Some output.users with Some items -> items | None -> []
end

module GetGroupPolicy = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_group_policy_request) -> [])
      ~input_serializer:(fun (request : get_group_policy_request) ->
        get_group_policy_request_to_query [] request)
      ~action:"GetGroupPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_group_policy_response_of_xml ~error_deserializer

  let request context (request : get_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetHumanReadableSummary = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_human_readable_summary_request) -> [])
      ~input_serializer:(fun (request : get_human_readable_summary_request) ->
        get_human_readable_summary_request_to_query [] request)
      ~action:"GetHumanReadableSummary" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_human_readable_summary_response_of_xml ~error_deserializer

  let request context (request : get_human_readable_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_human_readable_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceProfile = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_instance_profile_request) -> [])
      ~input_serializer:(fun (request : get_instance_profile_request) ->
        get_instance_profile_request_to_query [] request)
      ~action:"GetInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_instance_profile_response_of_xml ~error_deserializer

  let request context (request : get_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLoginProfile = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_login_profile_request) -> [])
      ~input_serializer:(fun (request : get_login_profile_request) ->
        get_login_profile_request_to_query [] request)
      ~action:"GetLoginProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_login_profile_response_of_xml ~error_deserializer

  let request context (request : get_login_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_login_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMFADevice = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_mfa_device_request) -> [])
      ~input_serializer:(fun (request : get_mfa_device_request) ->
        get_mfa_device_request_to_query [] request)
      ~action:"GetMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_mfa_device_response_of_xml ~error_deserializer

  let request context (request : get_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpenIDConnectProvider = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : get_open_id_connect_provider_request) ->
        get_open_id_connect_provider_request_to_query [] request)
      ~action:"GetOpenIDConnectProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_open_id_connect_provider_response_of_xml ~error_deserializer

  let request context (request : get_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOrganizationsAccessReport = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_organizations_access_report_request) -> [])
      ~input_serializer:(fun (request : get_organizations_access_report_request) ->
        get_organizations_access_report_request_to_query [] request)
      ~action:"GetOrganizationsAccessReport"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_organizations_access_report_response_of_xml ~error_deserializer

  let request context (request : get_organizations_access_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_organizations_access_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetOutboundWebIdentityFederationInfo = struct
  let error_to_string = function
    | `FeatureDisabledException _ -> "com.amazonaws.iam#FeatureDisabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "FeatureDisabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:feature_disabled_exception_of_xml
        with
        | Ok s -> `FeatureDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"GetOutboundWebIdentityFederationInfo"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_outbound_web_identity_federation_info_response_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_policy_request) -> [])
      ~input_serializer:(fun (request : get_policy_request) ->
        get_policy_request_to_query [] request)
      ~action:"GetPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_policy_response_of_xml ~error_deserializer

  let request context (request : get_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicyVersion = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_policy_version_request) -> [])
      ~input_serializer:(fun (request : get_policy_version_request) ->
        get_policy_version_request_to_query [] request)
      ~action:"GetPolicyVersion" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_policy_version_response_of_xml ~error_deserializer

  let request context (request : get_policy_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRole = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_role_request) -> [])
      ~input_serializer:(fun (request : get_role_request) -> get_role_request_to_query [] request)
      ~action:"GetRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_role_response_of_xml ~error_deserializer

  let request context (request : get_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRolePolicy = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_role_policy_request) -> [])
      ~input_serializer:(fun (request : get_role_policy_request) ->
        get_role_policy_request_to_query [] request)
      ~action:"GetRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_role_policy_response_of_xml ~error_deserializer

  let request context (request : get_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSAMLProvider = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_saml_provider_request) -> [])
      ~input_serializer:(fun (request : get_saml_provider_request) ->
        get_saml_provider_request_to_query [] request)
      ~action:"GetSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_saml_provider_response_of_xml ~error_deserializer

  let request context (request : get_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSSHPublicKey = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `UnrecognizedPublicKeyEncodingException _ ->
        "com.amazonaws.iam#UnrecognizedPublicKeyEncodingException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnrecognizedPublicKeyEncoding" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unrecognized_public_key_encoding_exception_of_xml
        with
        | Ok s -> `UnrecognizedPublicKeyEncodingException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : get_ssh_public_key_request) ->
        get_ssh_public_key_request_to_query [] request)
      ~action:"GetSSHPublicKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_ssh_public_key_response_of_xml ~error_deserializer

  let request context (request : get_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServerCertificate = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_server_certificate_request) -> [])
      ~input_serializer:(fun (request : get_server_certificate_request) ->
        get_server_certificate_request_to_query [] request)
      ~action:"GetServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:get_server_certificate_response_of_xml ~error_deserializer

  let request context (request : get_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceLastAccessedDetails = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_service_last_accessed_details_request) -> [])
      ~input_serializer:(fun (request : get_service_last_accessed_details_request) ->
        get_service_last_accessed_details_request_to_query [] request)
      ~action:"GetServiceLastAccessedDetails"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_service_last_accessed_details_response_of_xml ~error_deserializer

  let request context (request : get_service_last_accessed_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_last_accessed_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceLastAccessedDetailsWithEntities = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_service_last_accessed_details_with_entities_request) -> [])
      ~input_serializer:(fun (request : get_service_last_accessed_details_with_entities_request) ->
        get_service_last_accessed_details_with_entities_request_to_query [] request)
      ~action:"GetServiceLastAccessedDetailsWithEntities"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_service_last_accessed_details_with_entities_response_of_xml
      ~error_deserializer

  let request context (request : get_service_last_accessed_details_with_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_service_last_accessed_details_with_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetServiceLinkedRoleDeletionStatus = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_service_linked_role_deletion_status_request) -> [])
      ~input_serializer:(fun (request : get_service_linked_role_deletion_status_request) ->
        get_service_linked_role_deletion_status_request_to_query [] request)
      ~action:"GetServiceLinkedRoleDeletionStatus"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_service_linked_role_deletion_status_response_of_xml
      ~error_deserializer

  let request context (request : get_service_linked_role_deletion_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_service_linked_role_deletion_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUser = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_user_request) -> [])
      ~input_serializer:(fun (request : get_user_request) -> get_user_request_to_query [] request)
      ~action:"GetUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_user_response_of_xml ~error_deserializer

  let request context (request : get_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserPolicy = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_user_policy_request) -> [])
      ~input_serializer:(fun (request : get_user_policy_request) ->
        get_user_policy_request_to_query [] request)
      ~action:"GetUserPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:get_user_policy_response_of_xml ~error_deserializer

  let request context (request : get_user_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccessKeys = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_access_keys_request) -> [])
      ~input_serializer:(fun (request : list_access_keys_request) ->
        list_access_keys_request_to_query [] request)
      ~action:"ListAccessKeys" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_access_keys_response_of_xml ~error_deserializer

  let request context (request : list_access_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_access_keys_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_access_keys_request) (output : list_access_keys_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_access_keys_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_access_keys_response) =
    match Some output.access_key_metadata with Some items -> items | None -> []
end

module ListAccountAliases = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_account_aliases_request) -> [])
      ~input_serializer:(fun (request : list_account_aliases_request) ->
        list_account_aliases_request_to_query [] request)
      ~action:"ListAccountAliases" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_account_aliases_response_of_xml ~error_deserializer

  let request context (request : list_account_aliases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_aliases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_aliases_request) (output : list_account_aliases_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_account_aliases_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_aliases_response) =
    match Some output.account_aliases with Some items -> items | None -> []
end

module ListAttachedGroupPolicies = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_attached_group_policies_request) -> [])
      ~input_serializer:(fun (request : list_attached_group_policies_request) ->
        list_attached_group_policies_request_to_query [] request)
      ~action:"ListAttachedGroupPolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_attached_group_policies_response_of_xml ~error_deserializer

  let request context (request : list_attached_group_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attached_group_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attached_group_policies_request)
          (output : list_attached_group_policies_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_attached_group_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attached_group_policies_response) =
    match output.attached_policies with Some items -> items | None -> []
end

module ListAttachedRolePolicies = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_attached_role_policies_request) -> [])
      ~input_serializer:(fun (request : list_attached_role_policies_request) ->
        list_attached_role_policies_request_to_query [] request)
      ~action:"ListAttachedRolePolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_attached_role_policies_response_of_xml ~error_deserializer

  let request context (request : list_attached_role_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attached_role_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attached_role_policies_request)
          (output : list_attached_role_policies_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_attached_role_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attached_role_policies_response) =
    match output.attached_policies with Some items -> items | None -> []
end

module ListAttachedUserPolicies = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_attached_user_policies_request) -> [])
      ~input_serializer:(fun (request : list_attached_user_policies_request) ->
        list_attached_user_policies_request_to_query [] request)
      ~action:"ListAttachedUserPolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_attached_user_policies_response_of_xml ~error_deserializer

  let request context (request : list_attached_user_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attached_user_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attached_user_policies_request)
          (output : list_attached_user_policies_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_attached_user_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attached_user_policies_response) =
    match output.attached_policies with Some items -> items | None -> []
end

module ListDelegationRequests = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_delegation_requests_request) -> [])
      ~input_serializer:(fun (request : list_delegation_requests_request) ->
        list_delegation_requests_request_to_query [] request)
      ~action:"ListDelegationRequests" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_delegation_requests_response_of_xml ~error_deserializer

  let request context (request : list_delegation_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_delegation_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEntitiesForPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_entities_for_policy_request) -> [])
      ~input_serializer:(fun (request : list_entities_for_policy_request) ->
        list_entities_for_policy_request_to_query [] request)
      ~action:"ListEntitiesForPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_entities_for_policy_response_of_xml ~error_deserializer

  let request context (request : list_entities_for_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entities_for_policy_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entities_for_policy_request)
          (output : list_entities_for_policy_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_entities_for_policy_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListGroupPolicies = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_group_policies_request) -> [])
      ~input_serializer:(fun (request : list_group_policies_request) ->
        list_group_policies_request_to_query [] request)
      ~action:"ListGroupPolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_group_policies_response_of_xml ~error_deserializer

  let request context (request : list_group_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_group_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_group_policies_request) (output : list_group_policies_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_group_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_group_policies_response) =
    match Some output.policy_names with Some items -> items | None -> []
end

module ListGroups = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_groups_request) -> [])
      ~input_serializer:(fun (request : list_groups_request) ->
        list_groups_request_to_query [] request)
      ~action:"ListGroups" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_groups_response_of_xml ~error_deserializer

  let request context (request : list_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_request) (output : list_groups_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_groups_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_groups_response) =
    match Some output.groups with Some items -> items | None -> []
end

module ListGroupsForUser = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_groups_for_user_request) -> [])
      ~input_serializer:(fun (request : list_groups_for_user_request) ->
        list_groups_for_user_request_to_query [] request)
      ~action:"ListGroupsForUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_groups_for_user_response_of_xml ~error_deserializer

  let request context (request : list_groups_for_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_for_user_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_for_user_request) (output : list_groups_for_user_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_groups_for_user_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_groups_for_user_response) =
    match Some output.groups with Some items -> items | None -> []
end

module ListInstanceProfileTags = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_instance_profile_tags_request) -> [])
      ~input_serializer:(fun (request : list_instance_profile_tags_request) ->
        list_instance_profile_tags_request_to_query [] request)
      ~action:"ListInstanceProfileTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_instance_profile_tags_response_of_xml ~error_deserializer

  let request context (request : list_instance_profile_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_profile_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_profile_tags_request)
          (output : list_instance_profile_tags_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instance_profile_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_profile_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListInstanceProfiles = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_instance_profiles_request) -> [])
      ~input_serializer:(fun (request : list_instance_profiles_request) ->
        list_instance_profiles_request_to_query [] request)
      ~action:"ListInstanceProfiles" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_instance_profiles_response_of_xml ~error_deserializer

  let request context (request : list_instance_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_profiles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_profiles_request) (output : list_instance_profiles_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instance_profiles_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_profiles_response) =
    match Some output.instance_profiles with Some items -> items | None -> []
end

module ListInstanceProfilesForRole = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_instance_profiles_for_role_request) -> [])
      ~input_serializer:(fun (request : list_instance_profiles_for_role_request) ->
        list_instance_profiles_for_role_request_to_query [] request)
      ~action:"ListInstanceProfilesForRole"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_instance_profiles_for_role_response_of_xml ~error_deserializer

  let request context (request : list_instance_profiles_for_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_instance_profiles_for_role_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_instance_profiles_for_role_request)
          (output : list_instance_profiles_for_role_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_instance_profiles_for_role_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_instance_profiles_for_role_response) =
    match Some output.instance_profiles with Some items -> items | None -> []
end

module ListMFADeviceTags = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_mfa_device_tags_request) -> [])
      ~input_serializer:(fun (request : list_mfa_device_tags_request) ->
        list_mfa_device_tags_request_to_query [] request)
      ~action:"ListMFADeviceTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_mfa_device_tags_response_of_xml ~error_deserializer

  let request context (request : list_mfa_device_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mfa_device_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mfa_device_tags_request) (output : list_mfa_device_tags_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_mfa_device_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_mfa_device_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListMFADevices = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_mfa_devices_request) -> [])
      ~input_serializer:(fun (request : list_mfa_devices_request) ->
        list_mfa_devices_request_to_query [] request)
      ~action:"ListMFADevices" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_mfa_devices_response_of_xml ~error_deserializer

  let request context (request : list_mfa_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_mfa_devices_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_mfa_devices_request) (output : list_mfa_devices_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_mfa_devices_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_mfa_devices_response) =
    match Some output.mfa_devices with Some items -> items | None -> []
end

module ListOpenIDConnectProviderTags = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_open_id_connect_provider_tags_request) -> [])
      ~input_serializer:(fun (request : list_open_id_connect_provider_tags_request) ->
        list_open_id_connect_provider_tags_request_to_query [] request)
      ~action:"ListOpenIDConnectProviderTags"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_open_id_connect_provider_tags_response_of_xml ~error_deserializer

  let request context (request : list_open_id_connect_provider_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_open_id_connect_provider_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_open_id_connect_provider_tags_request)
          (output : list_open_id_connect_provider_tags_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_open_id_connect_provider_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_open_id_connect_provider_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListOpenIDConnectProviders = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_open_id_connect_providers_request) -> [])
      ~input_serializer:(fun (request : list_open_id_connect_providers_request) ->
        list_open_id_connect_providers_request_to_query [] request)
      ~action:"ListOpenIDConnectProviders" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_open_id_connect_providers_response_of_xml
      ~error_deserializer

  let request context (request : list_open_id_connect_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_open_id_connect_providers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListOrganizationsFeatures = struct
  let error_to_string = function
    | `AccountNotManagementOrDelegatedAdministratorException _ ->
        "com.amazonaws.iam#AccountNotManagementOrDelegatedAdministratorException"
    | `OrganizationNotFoundException _ -> "com.amazonaws.iam#OrganizationNotFoundException"
    | `OrganizationNotInAllFeaturesModeException _ ->
        "com.amazonaws.iam#OrganizationNotInAllFeaturesModeException"
    | `ServiceAccessNotEnabledException _ -> "com.amazonaws.iam#ServiceAccessNotEnabledException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AccountNotManagementOrDelegatedAdministratorException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:account_not_management_or_delegated_administrator_exception_of_xml
        with
        | Ok s -> `AccountNotManagementOrDelegatedAdministratorException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_found_exception_of_xml
        with
        | Ok s -> `OrganizationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OrganizationNotInAllFeaturesModeException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:organization_not_in_all_features_mode_exception_of_xml
        with
        | Ok s -> `OrganizationNotInAllFeaturesModeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceAccessNotEnabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_access_not_enabled_exception_of_xml
        with
        | Ok s -> `ServiceAccessNotEnabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_organizations_features_request) -> [])
      ~input_serializer:(fun (request : list_organizations_features_request) ->
        list_organizations_features_request_to_query [] request)
      ~action:"ListOrganizationsFeatures" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_organizations_features_response_of_xml ~error_deserializer

  let request context (request : list_organizations_features_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_organizations_features_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPolicies = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_policies_request) -> [])
      ~input_serializer:(fun (request : list_policies_request) ->
        list_policies_request_to_query [] request)
      ~action:"ListPolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_policies_response_of_xml ~error_deserializer

  let request context (request : list_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policies_request) (output : list_policies_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_policies_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policies_response) =
    match output.policies with Some items -> items | None -> []
end

module ListPoliciesGrantingServiceAccess = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_policies_granting_service_access_request) -> [])
      ~input_serializer:(fun (request : list_policies_granting_service_access_request) ->
        list_policies_granting_service_access_request_to_query [] request)
      ~action:"ListPoliciesGrantingServiceAccess"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_policies_granting_service_access_response_of_xml ~error_deserializer

  let request context (request : list_policies_granting_service_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_granting_service_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListPolicyTags = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_policy_tags_request) -> [])
      ~input_serializer:(fun (request : list_policy_tags_request) ->
        list_policy_tags_request_to_query [] request)
      ~action:"ListPolicyTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_policy_tags_response_of_xml ~error_deserializer

  let request context (request : list_policy_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policy_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policy_tags_request) (output : list_policy_tags_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_policy_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policy_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListPolicyVersions = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_policy_versions_request) -> [])
      ~input_serializer:(fun (request : list_policy_versions_request) ->
        list_policy_versions_request_to_query [] request)
      ~action:"ListPolicyVersions" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_policy_versions_response_of_xml ~error_deserializer

  let request context (request : list_policy_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policy_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policy_versions_request) (output : list_policy_versions_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_policy_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policy_versions_response) =
    match output.versions with Some items -> items | None -> []
end

module ListRolePolicies = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_role_policies_request) -> [])
      ~input_serializer:(fun (request : list_role_policies_request) ->
        list_role_policies_request_to_query [] request)
      ~action:"ListRolePolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_role_policies_response_of_xml ~error_deserializer

  let request context (request : list_role_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_role_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_role_policies_request) (output : list_role_policies_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_role_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_role_policies_response) =
    match Some output.policy_names with Some items -> items | None -> []
end

module ListRoleTags = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_role_tags_request) -> [])
      ~input_serializer:(fun (request : list_role_tags_request) ->
        list_role_tags_request_to_query [] request)
      ~action:"ListRoleTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_role_tags_response_of_xml ~error_deserializer

  let request context (request : list_role_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_role_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_role_tags_request) (output : list_role_tags_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_role_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_role_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListRoles = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_roles_request) -> [])
      ~input_serializer:(fun (request : list_roles_request) ->
        list_roles_request_to_query [] request)
      ~action:"ListRoles" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_roles_response_of_xml ~error_deserializer

  let request context (request : list_roles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_roles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_roles_request) (output : list_roles_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_roles_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_roles_response) =
    match Some output.roles with Some items -> items | None -> []
end

module ListSAMLProviderTags = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_saml_provider_tags_request) -> [])
      ~input_serializer:(fun (request : list_saml_provider_tags_request) ->
        list_saml_provider_tags_request_to_query [] request)
      ~action:"ListSAMLProviderTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_saml_provider_tags_response_of_xml ~error_deserializer

  let request context (request : list_saml_provider_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_saml_provider_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_saml_provider_tags_request)
          (output : list_saml_provider_tags_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_saml_provider_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_saml_provider_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListSAMLProviders = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_saml_providers_request) -> [])
      ~input_serializer:(fun (request : list_saml_providers_request) ->
        list_saml_providers_request_to_query [] request)
      ~action:"ListSAMLProviders" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_saml_providers_response_of_xml ~error_deserializer

  let request context (request : list_saml_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_saml_providers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSSHPublicKeys = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_ssh_public_keys_request) -> [])
      ~input_serializer:(fun (request : list_ssh_public_keys_request) ->
        list_ssh_public_keys_request_to_query [] request)
      ~action:"ListSSHPublicKeys" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_ssh_public_keys_response_of_xml ~error_deserializer

  let request context (request : list_ssh_public_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ssh_public_keys_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ssh_public_keys_request) (output : list_ssh_public_keys_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_ssh_public_keys_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_ssh_public_keys_response) =
    match output.ssh_public_keys with Some items -> items | None -> []
end

module ListServerCertificateTags = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_server_certificate_tags_request) -> [])
      ~input_serializer:(fun (request : list_server_certificate_tags_request) ->
        list_server_certificate_tags_request_to_query [] request)
      ~action:"ListServerCertificateTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_server_certificate_tags_response_of_xml ~error_deserializer

  let request context (request : list_server_certificate_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_server_certificate_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_server_certificate_tags_request)
          (output : list_server_certificate_tags_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_server_certificate_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_server_certificate_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListServerCertificates = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_server_certificates_request) -> [])
      ~input_serializer:(fun (request : list_server_certificates_request) ->
        list_server_certificates_request_to_query [] request)
      ~action:"ListServerCertificates" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_server_certificates_response_of_xml ~error_deserializer

  let request context (request : list_server_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_server_certificates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_server_certificates_request)
          (output : list_server_certificates_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_server_certificates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_server_certificates_response) =
    match Some output.server_certificate_metadata_list with Some items -> items | None -> []
end

module ListServiceSpecificCredentials = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceNotSupportedException _ -> "com.amazonaws.iam#ServiceNotSupportedException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NotSupportedService" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_not_supported_exception_of_xml
        with
        | Ok s -> `ServiceNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_service_specific_credentials_request) -> [])
      ~input_serializer:(fun (request : list_service_specific_credentials_request) ->
        list_service_specific_credentials_request_to_query [] request)
      ~action:"ListServiceSpecificCredentials"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_service_specific_credentials_response_of_xml ~error_deserializer

  let request context (request : list_service_specific_credentials_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_specific_credentials_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSigningCertificates = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_signing_certificates_request) -> [])
      ~input_serializer:(fun (request : list_signing_certificates_request) ->
        list_signing_certificates_request_to_query [] request)
      ~action:"ListSigningCertificates" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_signing_certificates_response_of_xml ~error_deserializer

  let request context (request : list_signing_certificates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_signing_certificates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_signing_certificates_request)
          (output : list_signing_certificates_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_signing_certificates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_signing_certificates_response) =
    match Some output.certificates with Some items -> items | None -> []
end

module ListUserPolicies = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_user_policies_request) -> [])
      ~input_serializer:(fun (request : list_user_policies_request) ->
        list_user_policies_request_to_query [] request)
      ~action:"ListUserPolicies" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_user_policies_response_of_xml ~error_deserializer

  let request context (request : list_user_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_user_policies_request) (output : list_user_policies_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_user_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_user_policies_response) =
    match Some output.policy_names with Some items -> items | None -> []
end

module ListUserTags = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_user_tags_request) -> [])
      ~input_serializer:(fun (request : list_user_tags_request) ->
        list_user_tags_request_to_query [] request)
      ~action:"ListUserTags" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_user_tags_response_of_xml ~error_deserializer

  let request context (request : list_user_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_user_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_user_tags_request) (output : list_user_tags_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_user_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_user_tags_response) =
    match Some output.tags with Some items -> items | None -> []
end

module ListUsers = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        list_users_request_to_query [] request)
      ~action:"ListUsers" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:list_users_response_of_xml ~error_deserializer

  let request context (request : list_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_users_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_users_request) (output : list_users_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_users_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_users_response) =
    match Some output.users with Some items -> items | None -> []
end

module ListVirtualMFADevices = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_virtual_mfa_devices_request) -> [])
      ~input_serializer:(fun (request : list_virtual_mfa_devices_request) ->
        list_virtual_mfa_devices_request_to_query [] request)
      ~action:"ListVirtualMFADevices" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:list_virtual_mfa_devices_response_of_xml ~error_deserializer

  let request context (request : list_virtual_mfa_devices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_virtual_mfa_devices_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_virtual_mfa_devices_request)
          (output : list_virtual_mfa_devices_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_virtual_mfa_devices_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_virtual_mfa_devices_response) =
    match Some output.virtual_mfa_devices with Some items -> items | None -> []
end

module PutGroupPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_group_policy_request) -> [])
      ~input_serializer:(fun (request : put_group_policy_request) ->
        put_group_policy_request_to_query [] request)
      ~action:"PutGroupPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRolePermissionsBoundary = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyNotAttachableException _ -> "com.amazonaws.iam#PolicyNotAttachableException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyNotAttachable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_not_attachable_exception_of_xml
        with
        | Ok s -> `PolicyNotAttachableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_role_permissions_boundary_request) -> [])
      ~input_serializer:(fun (request : put_role_permissions_boundary_request) ->
        put_role_permissions_boundary_request_to_query [] request)
      ~action:"PutRolePermissionsBoundary" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_role_permissions_boundary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_role_permissions_boundary_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRolePolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_role_policy_request) -> [])
      ~input_serializer:(fun (request : put_role_policy_request) ->
        put_role_policy_request_to_query [] request)
      ~action:"PutRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutUserPermissionsBoundary = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyNotAttachableException _ -> "com.amazonaws.iam#PolicyNotAttachableException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyNotAttachable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_not_attachable_exception_of_xml
        with
        | Ok s -> `PolicyNotAttachableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_user_permissions_boundary_request) -> [])
      ~input_serializer:(fun (request : put_user_permissions_boundary_request) ->
        put_user_permissions_boundary_request_to_query [] request)
      ~action:"PutUserPermissionsBoundary" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_user_permissions_boundary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_user_permissions_boundary_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutUserPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_user_policy_request) -> [])
      ~input_serializer:(fun (request : put_user_policy_request) ->
        put_user_policy_request_to_query [] request)
      ~action:"PutUserPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_user_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_user_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectDelegationRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reject_delegation_request_request) -> [])
      ~input_serializer:(fun (request : reject_delegation_request_request) ->
        reject_delegation_request_request_to_query [] request)
      ~action:"RejectDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : reject_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveClientIDFromOpenIDConnectProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_client_id_from_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : remove_client_id_from_open_id_connect_provider_request) ->
        remove_client_id_from_open_id_connect_provider_request_to_query [] request)
      ~action:"RemoveClientIDFromOpenIDConnectProvider"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : remove_client_id_from_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : remove_client_id_from_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveRoleFromInstanceProfile = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_role_from_instance_profile_request) -> [])
      ~input_serializer:(fun (request : remove_role_from_instance_profile_request) ->
        remove_role_from_instance_profile_request_to_query [] request)
      ~action:"RemoveRoleFromInstanceProfile"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : remove_role_from_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_role_from_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveUserFromGroup = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_user_from_group_request) -> [])
      ~input_serializer:(fun (request : remove_user_from_group_request) ->
        remove_user_from_group_request_to_query [] request)
      ~action:"RemoveUserFromGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : remove_user_from_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_user_from_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetServiceSpecificCredential = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reset_service_specific_credential_request) -> [])
      ~input_serializer:(fun (request : reset_service_specific_credential_request) ->
        reset_service_specific_credential_request_to_query [] request)
      ~action:"ResetServiceSpecificCredential"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:reset_service_specific_credential_response_of_xml ~error_deserializer

  let request context (request : reset_service_specific_credential_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_service_specific_credential_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResyncMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidAuthenticationCodeException _ ->
        "com.amazonaws.iam#InvalidAuthenticationCodeException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidAuthenticationCode" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_authentication_code_exception_of_xml
        with
        | Ok s -> `InvalidAuthenticationCodeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : resync_mfa_device_request) -> [])
      ~input_serializer:(fun (request : resync_mfa_device_request) ->
        resync_mfa_device_request_to_query [] request)
      ~action:"ResyncMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : resync_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resync_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendDelegationToken = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : send_delegation_token_request) -> [])
      ~input_serializer:(fun (request : send_delegation_token_request) ->
        send_delegation_token_request_to_query [] request)
      ~action:"SendDelegationToken" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : send_delegation_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_delegation_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetDefaultPolicyVersion = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_default_policy_version_request) -> [])
      ~input_serializer:(fun (request : set_default_policy_version_request) ->
        set_default_policy_version_request_to_query [] request)
      ~action:"SetDefaultPolicyVersion" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_default_policy_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_default_policy_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetSecurityTokenServicePreferences = struct
  let error_to_string = function
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_security_token_service_preferences_request) -> [])
      ~input_serializer:(fun (request : set_security_token_service_preferences_request) ->
        set_security_token_service_preferences_request_to_query [] request)
      ~action:"SetSecurityTokenServicePreferences"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : set_security_token_service_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_security_token_service_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module SimulateCustomPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `PolicyEvaluationException _ -> "com.amazonaws.iam#PolicyEvaluationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyEvaluation" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_evaluation_exception_of_xml
        with
        | Ok s -> `PolicyEvaluationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : simulate_custom_policy_request) -> [])
      ~input_serializer:(fun (request : simulate_custom_policy_request) ->
        simulate_custom_policy_request_to_query [] request)
      ~action:"SimulateCustomPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:simulate_policy_response_of_xml ~error_deserializer

  let request context (request : simulate_custom_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : simulate_custom_policy_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : simulate_custom_policy_request) (output : simulate_policy_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : simulate_custom_policy_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : simulate_policy_response) =
    match output.evaluation_results with Some items -> items | None -> []
end

module SimulatePrincipalPolicy = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PolicyEvaluationException _ -> "com.amazonaws.iam#PolicyEvaluationException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PolicyEvaluation" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:policy_evaluation_exception_of_xml
        with
        | Ok s -> `PolicyEvaluationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : simulate_principal_policy_request) -> [])
      ~input_serializer:(fun (request : simulate_principal_policy_request) ->
        simulate_principal_policy_request_to_query [] request)
      ~action:"SimulatePrincipalPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:simulate_policy_response_of_xml ~error_deserializer

  let request context (request : simulate_principal_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : simulate_principal_policy_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : simulate_principal_policy_request) (output : simulate_policy_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : simulate_principal_policy_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : simulate_policy_response) =
    match output.evaluation_results with Some items -> items | None -> []
end

module TagInstanceProfile = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_instance_profile_request) -> [])
      ~input_serializer:(fun (request : tag_instance_profile_request) ->
        tag_instance_profile_request_to_query [] request)
      ~action:"TagInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : tag_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_mfa_device_request) -> [])
      ~input_serializer:(fun (request : tag_mfa_device_request) ->
        tag_mfa_device_request_to_query [] request)
      ~action:"TagMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : tag_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagOpenIDConnectProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : tag_open_id_connect_provider_request) ->
        tag_open_id_connect_provider_request_to_query [] request)
      ~action:"TagOpenIDConnectProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : tag_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagPolicy = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_policy_request) -> [])
      ~input_serializer:(fun (request : tag_policy_request) ->
        tag_policy_request_to_query [] request)
      ~action:"TagPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : tag_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagRole = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_role_request) -> [])
      ~input_serializer:(fun (request : tag_role_request) -> tag_role_request_to_query [] request)
      ~action:"TagRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : tag_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagSAMLProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_saml_provider_request) -> [])
      ~input_serializer:(fun (request : tag_saml_provider_request) ->
        tag_saml_provider_request_to_query [] request)
      ~action:"TagSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : tag_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagServerCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_server_certificate_request) -> [])
      ~input_serializer:(fun (request : tag_server_certificate_request) ->
        tag_server_certificate_request_to_query [] request)
      ~action:"TagServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : tag_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagUser = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_user_request) -> [])
      ~input_serializer:(fun (request : tag_user_request) -> tag_user_request_to_query [] request)
      ~action:"TagUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : tag_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagInstanceProfile = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_instance_profile_request) -> [])
      ~input_serializer:(fun (request : untag_instance_profile_request) ->
        untag_instance_profile_request_to_query [] request)
      ~action:"UntagInstanceProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : untag_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagMFADevice = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_mfa_device_request) -> [])
      ~input_serializer:(fun (request : untag_mfa_device_request) ->
        untag_mfa_device_request_to_query [] request)
      ~action:"UntagMFADevice" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : untag_mfa_device_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_mfa_device_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagOpenIDConnectProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_open_id_connect_provider_request) -> [])
      ~input_serializer:(fun (request : untag_open_id_connect_provider_request) ->
        untag_open_id_connect_provider_request_to_query [] request)
      ~action:"UntagOpenIDConnectProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : untag_open_id_connect_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_open_id_connect_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagPolicy = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_policy_request) -> [])
      ~input_serializer:(fun (request : untag_policy_request) ->
        untag_policy_request_to_query [] request)
      ~action:"UntagPolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : untag_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagRole = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_role_request) -> [])
      ~input_serializer:(fun (request : untag_role_request) ->
        untag_role_request_to_query [] request)
      ~action:"UntagRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : untag_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagSAMLProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_saml_provider_request) -> [])
      ~input_serializer:(fun (request : untag_saml_provider_request) ->
        untag_saml_provider_request_to_query [] request)
      ~action:"UntagSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : untag_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagServerCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_server_certificate_request) -> [])
      ~input_serializer:(fun (request : untag_server_certificate_request) ->
        untag_server_certificate_request_to_query [] request)
      ~action:"UntagServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : untag_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagUser = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_user_request) -> [])
      ~input_serializer:(fun (request : untag_user_request) ->
        untag_user_request_to_query [] request)
      ~action:"UntagUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : untag_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccessKey = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_access_key_request) -> [])
      ~input_serializer:(fun (request : update_access_key_request) ->
        update_access_key_request_to_query [] request)
      ~action:"UpdateAccessKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_access_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_access_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountPasswordPolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_account_password_policy_request) -> [])
      ~input_serializer:(fun (request : update_account_password_policy_request) ->
        update_account_password_policy_request_to_query [] request)
      ~action:"UpdateAccountPasswordPolicy"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_account_password_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_password_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAssumeRolePolicy = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.iam#MalformedPolicyDocumentException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedPolicyDocument" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_policy_document_exception_of_xml
        with
        | Ok s -> `MalformedPolicyDocumentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_assume_role_policy_request) -> [])
      ~input_serializer:(fun (request : update_assume_role_policy_request) ->
        update_assume_role_policy_request_to_query [] request)
      ~action:"UpdateAssumeRolePolicy" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_assume_role_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_assume_role_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDelegationRequest = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_delegation_request_request) -> [])
      ~input_serializer:(fun (request : update_delegation_request_request) ->
        update_delegation_request_request_to_query [] request)
      ~action:"UpdateDelegationRequest" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_delegation_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_delegation_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGroup = struct
  let error_to_string = function
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_group_request) -> [])
      ~input_serializer:(fun (request : update_group_request) ->
        update_group_request_to_query [] request)
      ~action:"UpdateGroup" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLoginProfile = struct
  let error_to_string = function
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `PasswordPolicyViolationException _ -> "com.amazonaws.iam#PasswordPolicyViolationException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PasswordPolicyViolation" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:password_policy_violation_exception_of_xml
        with
        | Ok s -> `PasswordPolicyViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_login_profile_request) -> [])
      ~input_serializer:(fun (request : update_login_profile_request) ->
        update_login_profile_request_to_query [] request)
      ~action:"UpdateLoginProfile" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_login_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_login_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOpenIDConnectProviderThumbprint = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_open_id_connect_provider_thumbprint_request) -> [])
      ~input_serializer:(fun (request : update_open_id_connect_provider_thumbprint_request) ->
        update_open_id_connect_provider_thumbprint_request_to_query [] request)
      ~action:"UpdateOpenIDConnectProviderThumbprint"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_open_id_connect_provider_thumbprint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_open_id_connect_provider_thumbprint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRole = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_role_request) -> [])
      ~input_serializer:(fun (request : update_role_request) ->
        update_role_request_to_query [] request)
      ~action:"UpdateRole" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:update_role_response_of_xml ~error_deserializer

  let request context (request : update_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRoleDescription = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | `UnmodifiableEntityException _ -> "com.amazonaws.iam#UnmodifiableEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnmodifiableEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unmodifiable_entity_exception_of_xml
        with
        | Ok s -> `UnmodifiableEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_role_description_request) -> [])
      ~input_serializer:(fun (request : update_role_description_request) ->
        update_role_description_request_to_query [] request)
      ~action:"UpdateRoleDescription" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:update_role_description_response_of_xml ~error_deserializer

  let request context (request : update_role_description_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_role_description_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSAMLProvider = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_saml_provider_request) -> [])
      ~input_serializer:(fun (request : update_saml_provider_request) ->
        update_saml_provider_request_to_query [] request)
      ~action:"UpdateSAMLProvider" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:update_saml_provider_response_of_xml ~error_deserializer

  let request context (request : update_saml_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_saml_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSSHPublicKey = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : update_ssh_public_key_request) ->
        update_ssh_public_key_request_to_query [] request)
      ~action:"UpdateSSHPublicKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServerCertificate = struct
  let error_to_string = function
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_server_certificate_request) -> [])
      ~input_serializer:(fun (request : update_server_certificate_request) ->
        update_server_certificate_request_to_query [] request)
      ~action:"UpdateServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServiceSpecificCredential = struct
  let error_to_string = function
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_service_specific_credential_request) -> [])
      ~input_serializer:(fun (request : update_service_specific_credential_request) ->
        update_service_specific_credential_request_to_query [] request)
      ~action:"UpdateServiceSpecificCredential"
      ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_service_specific_credential_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_specific_credential_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSigningCertificate = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_signing_certificate_request) -> [])
      ~input_serializer:(fun (request : update_signing_certificate_request) ->
        update_signing_certificate_request_to_query [] request)
      ~action:"UpdateSigningCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : update_signing_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_signing_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUser = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `EntityTemporarilyUnmodifiableException _ ->
        "com.amazonaws.iam#EntityTemporarilyUnmodifiableException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityTemporarilyUnmodifiable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_temporarily_unmodifiable_exception_of_xml
        with
        | Ok s -> `EntityTemporarilyUnmodifiableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_user_request) -> [])
      ~input_serializer:(fun (request : update_user_request) ->
        update_user_request_to_query [] request)
      ~action:"UpdateUser" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadSSHPublicKey = struct
  let error_to_string = function
    | `DuplicateSSHPublicKeyException _ -> "com.amazonaws.iam#DuplicateSSHPublicKeyException"
    | `InvalidPublicKeyException _ -> "com.amazonaws.iam#InvalidPublicKeyException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `UnrecognizedPublicKeyEncodingException _ ->
        "com.amazonaws.iam#UnrecognizedPublicKeyEncodingException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DuplicateSSHPublicKey" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_ssh_public_key_exception_of_xml
        with
        | Ok s -> `DuplicateSSHPublicKeyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidPublicKey" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_public_key_exception_of_xml
        with
        | Ok s -> `InvalidPublicKeyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnrecognizedPublicKeyEncoding" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unrecognized_public_key_encoding_exception_of_xml
        with
        | Ok s -> `UnrecognizedPublicKeyEncodingException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : upload_ssh_public_key_request) -> [])
      ~input_serializer:(fun (request : upload_ssh_public_key_request) ->
        upload_ssh_public_key_request_to_query [] request)
      ~action:"UploadSSHPublicKey" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:upload_ssh_public_key_response_of_xml ~error_deserializer

  let request context (request : upload_ssh_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_ssh_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadServerCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.iam#InvalidInputException"
    | `KeyPairMismatchException _ -> "com.amazonaws.iam#KeyPairMismatchException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedCertificateException _ -> "com.amazonaws.iam#MalformedCertificateException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_input_exception_of_xml
        with
        | Ok s -> `InvalidInputException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KeyPairMismatch" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:key_pair_mismatch_exception_of_xml
        with
        | Ok s -> `KeyPairMismatchException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedCertificate" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_certificate_exception_of_xml
        with
        | Ok s -> `MalformedCertificateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : upload_server_certificate_request) -> [])
      ~input_serializer:(fun (request : upload_server_certificate_request) ->
        upload_server_certificate_request_to_query [] request)
      ~action:"UploadServerCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:upload_server_certificate_response_of_xml ~error_deserializer

  let request context (request : upload_server_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_server_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadSigningCertificate = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.iam#ConcurrentModificationException"
    | `DuplicateCertificateException _ -> "com.amazonaws.iam#DuplicateCertificateException"
    | `EntityAlreadyExistsException _ -> "com.amazonaws.iam#EntityAlreadyExistsException"
    | `InvalidCertificateException _ -> "com.amazonaws.iam#InvalidCertificateException"
    | `LimitExceededException _ -> "com.amazonaws.iam#LimitExceededException"
    | `MalformedCertificateException _ -> "com.amazonaws.iam#MalformedCertificateException"
    | `NoSuchEntityException _ -> "com.amazonaws.iam#NoSuchEntityException"
    | `ServiceFailureException _ -> "com.amazonaws.iam#ServiceFailureException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModification" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateCertificate" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_certificate_exception_of_xml
        with
        | Ok s -> `DuplicateCertificateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "EntityAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:entity_already_exists_exception_of_xml
        with
        | Ok s -> `EntityAlreadyExistsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCertificate" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_certificate_exception_of_xml
        with
        | Ok s -> `InvalidCertificateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MalformedCertificate" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:malformed_certificate_exception_of_xml
        with
        | Ok s -> `MalformedCertificateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoSuchEntity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_such_entity_exception_of_xml
        with
        | Ok s -> `NoSuchEntityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_failure_exception_of_xml
        with
        | Ok s -> `ServiceFailureException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : upload_signing_certificate_request) -> [])
      ~input_serializer:(fun (request : upload_signing_certificate_request) ->
        upload_signing_certificate_request_to_query [] request)
      ~action:"UploadSigningCertificate" ~xmlNamespace:"https://iam.amazonaws.com/doc/2010-05-08/"
      ~service ~output_deserializer:upload_signing_certificate_response_of_xml ~error_deserializer

  let request context (request : upload_signing_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_signing_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let instance_profile_exists =
    {
      Smaws_Lib.Waiter.name = "InstanceProfileExists";
      operation = GetInstanceProfile.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "NoSuchEntityException";
          };
        ];
      min_delay = 1.;
      max_delay = 120.;
    }

  let wait_until_instance_profile_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait instance_profile_exists input

  let policy_exists =
    {
      Smaws_Lib.Waiter.name = "PolicyExists";
      operation = GetPolicy.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "NoSuchEntity";
          };
        ];
      min_delay = 1.;
      max_delay = 120.;
    }

  let wait_until_policy_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait policy_exists input

  let role_exists =
    {
      Smaws_Lib.Waiter.name = "RoleExists";
      operation = GetRole.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "NoSuchEntity";
          };
        ];
      min_delay = 1.;
      max_delay = 120.;
    }

  let wait_until_role_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait role_exists input

  let user_exists =
    {
      Smaws_Lib.Waiter.name = "UserExists";
      operation = GetUser.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "NoSuchEntity";
          };
        ];
      min_delay = 1.;
      max_delay = 120.;
    }

  let wait_until_user_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait user_exists input
end
