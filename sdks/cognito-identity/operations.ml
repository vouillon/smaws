open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ExternalServiceException of external_service_exception
    | `InvalidIdentityPoolConfigurationException of invalid_identity_pool_configuration_exception
    | `DeveloperUserAlreadyRegisteredException of developer_user_already_registered_exception
    | `ConcurrentModificationException of concurrent_modification_exception ]

  let error_to_string = function
    | `InternalErrorException _ -> "com.amazonaws.cognitoidentity#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.cognitoidentity#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cognitoidentity#LimitExceededException"
    | `NotAuthorizedException _ -> "com.amazonaws.cognitoidentity#NotAuthorizedException"
    | `ResourceConflictException _ -> "com.amazonaws.cognitoidentity#ResourceConflictException"
    | `TooManyRequestsException _ -> "com.amazonaws.cognitoidentity#TooManyRequestsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cognitoidentity#ResourceNotFoundException"
    | `ExternalServiceException _ -> "com.amazonaws.cognitoidentity#ExternalServiceException"
    | `InvalidIdentityPoolConfigurationException _ ->
        "com.amazonaws.cognitoidentity#InvalidIdentityPoolConfigurationException"
    | `DeveloperUserAlreadyRegisteredException _ ->
        "com.amazonaws.cognitoidentity#DeveloperUserAlreadyRegisteredException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cognitoidentity#ConcurrentModificationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _, "ResourceConflictException" ->
          `ResourceConflictException
            (Json_deserializers.resource_conflict_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ExternalServiceException" ->
          `ExternalServiceException
            (Json_deserializers.external_service_exception_of_yojson tree path)
      | _, "InvalidIdentityPoolConfigurationException" ->
          `InvalidIdentityPoolConfigurationException
            (Json_deserializers.invalid_identity_pool_configuration_exception_of_yojson tree path)
      | _, "DeveloperUserAlreadyRegisteredException" ->
          `DeveloperUserAlreadyRegisteredException
            (Json_deserializers.developer_user_already_registered_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateIdentityPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_identity_pool_input) -> [])
      ~input_serializer:(fun (request : create_identity_pool_input) ->
        Json_serializers.create_identity_pool_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.CreateIdentityPool" ~service
      ~output_deserializer:Json_deserializers.identity_pool_of_yojson ~error_deserializer

  let request context (request : create_identity_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_identity_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentities = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identities_input) -> [])
      ~input_serializer:(fun (request : delete_identities_input) ->
        Json_serializers.delete_identities_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.DeleteIdentities" ~service
      ~output_deserializer:Json_deserializers.delete_identities_response_of_yojson
      ~error_deserializer

  let request context (request : delete_identities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identities_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentityPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identity_pool_input) -> [])
      ~input_serializer:(fun (request : delete_identity_pool_input) ->
        Json_serializers.delete_identity_pool_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.DeleteIdentityPool" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_identity_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_identity_input) -> [])
      ~input_serializer:(fun (request : describe_identity_input) ->
        Json_serializers.describe_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.DescribeIdentity" ~service
      ~output_deserializer:Json_deserializers.identity_description_of_yojson ~error_deserializer

  let request context (request : describe_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdentityPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_identity_pool_input) -> [])
      ~input_serializer:(fun (request : describe_identity_pool_input) ->
        Json_serializers.describe_identity_pool_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.DescribeIdentityPool" ~service
      ~output_deserializer:Json_deserializers.identity_pool_of_yojson ~error_deserializer

  let request context (request : describe_identity_pool_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_identity_pool_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCredentialsForIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExternalServiceException of external_service_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidIdentityPoolConfigurationException of invalid_identity_pool_configuration_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_credentials_for_identity_input) -> [])
      ~input_serializer:(fun (request : get_credentials_for_identity_input) ->
        Json_serializers.get_credentials_for_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetCredentialsForIdentity" ~service
      ~output_deserializer:Json_deserializers.get_credentials_for_identity_response_of_yojson
      ~error_deserializer

  let request context (request : get_credentials_for_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_credentials_for_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetId = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExternalServiceException of external_service_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_id_input) -> [])
      ~input_serializer:(fun (request : get_id_input) ->
        Json_serializers.get_id_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetId" ~service
      ~output_deserializer:Json_deserializers.get_id_response_of_yojson ~error_deserializer

  let request context (request : get_id_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_id_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityPoolRoles = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_identity_pool_roles_input) -> [])
      ~input_serializer:(fun (request : get_identity_pool_roles_input) ->
        Json_serializers.get_identity_pool_roles_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetIdentityPoolRoles" ~service
      ~output_deserializer:Json_deserializers.get_identity_pool_roles_response_of_yojson
      ~error_deserializer

  let request context (request : get_identity_pool_roles_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_pool_roles_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpenIdToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExternalServiceException of external_service_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_open_id_token_input) -> [])
      ~input_serializer:(fun (request : get_open_id_token_input) ->
        Json_serializers.get_open_id_token_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetOpenIdToken" ~service
      ~output_deserializer:Json_deserializers.get_open_id_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_open_id_token_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_open_id_token_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOpenIdTokenForDeveloperIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeveloperUserAlreadyRegisteredException of developer_user_already_registered_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_open_id_token_for_developer_identity_input) -> [])
      ~input_serializer:(fun (request : get_open_id_token_for_developer_identity_input) ->
        Json_serializers.get_open_id_token_for_developer_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetOpenIdTokenForDeveloperIdentity" ~service
      ~output_deserializer:
        Json_deserializers.get_open_id_token_for_developer_identity_response_of_yojson
      ~error_deserializer

  let request context (request : get_open_id_token_for_developer_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_open_id_token_for_developer_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPrincipalTagAttributeMap = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_principal_tag_attribute_map_input) -> [])
      ~input_serializer:(fun (request : get_principal_tag_attribute_map_input) ->
        Json_serializers.get_principal_tag_attribute_map_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.GetPrincipalTagAttributeMap" ~service
      ~output_deserializer:Json_deserializers.get_principal_tag_attribute_map_response_of_yojson
      ~error_deserializer

  let request context (request : get_principal_tag_attribute_map_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_principal_tag_attribute_map_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListIdentities = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_identities_input) -> [])
      ~input_serializer:(fun (request : list_identities_input) ->
        Json_serializers.list_identities_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.ListIdentities" ~service
      ~output_deserializer:Json_deserializers.list_identities_response_of_yojson ~error_deserializer

  let request context (request : list_identities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identities_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListIdentityPools = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_identity_pools_input) -> [])
      ~input_serializer:(fun (request : list_identity_pools_input) ->
        Json_serializers.list_identity_pools_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.ListIdentityPools" ~service
      ~output_deserializer:Json_deserializers.list_identity_pools_response_of_yojson
      ~error_deserializer

  let request context (request : list_identity_pools_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identity_pools_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_identity_pools_input) (output : list_identity_pools_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_identity_pools_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_identity_pools_response) =
    match output.identity_pools with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module LookupDeveloperIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : lookup_developer_identity_input) -> [])
      ~input_serializer:(fun (request : lookup_developer_identity_input) ->
        Json_serializers.lookup_developer_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.LookupDeveloperIdentity" ~service
      ~output_deserializer:Json_deserializers.lookup_developer_identity_response_of_yojson
      ~error_deserializer

  let request context (request : lookup_developer_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : lookup_developer_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module MergeDeveloperIdentities = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : merge_developer_identities_input) -> [])
      ~input_serializer:(fun (request : merge_developer_identities_input) ->
        Json_serializers.merge_developer_identities_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.MergeDeveloperIdentities" ~service
      ~output_deserializer:Json_deserializers.merge_developer_identities_response_of_yojson
      ~error_deserializer

  let request context (request : merge_developer_identities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : merge_developer_identities_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetIdentityPoolRoles = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_identity_pool_roles_input) -> [])
      ~input_serializer:(fun (request : set_identity_pool_roles_input) ->
        Json_serializers.set_identity_pool_roles_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.SetIdentityPoolRoles" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : set_identity_pool_roles_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_identity_pool_roles_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetPrincipalTagAttributeMap = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_principal_tag_attribute_map_input) -> [])
      ~input_serializer:(fun (request : set_principal_tag_attribute_map_input) ->
        Json_serializers.set_principal_tag_attribute_map_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.SetPrincipalTagAttributeMap" ~service
      ~output_deserializer:Json_deserializers.set_principal_tag_attribute_map_response_of_yojson
      ~error_deserializer

  let request context (request : set_principal_tag_attribute_map_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_principal_tag_attribute_map_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UnlinkDeveloperIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unlink_developer_identity_input) -> [])
      ~input_serializer:(fun (request : unlink_developer_identity_input) ->
        Json_serializers.unlink_developer_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.UnlinkDeveloperIdentity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : unlink_developer_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unlink_developer_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module UnlinkIdentity = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExternalServiceException of external_service_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : unlink_identity_input) -> [])
      ~input_serializer:(fun (request : unlink_identity_input) ->
        Json_serializers.unlink_identity_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.UnlinkIdentity" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : unlink_identity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unlink_identity_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIdentityPool = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalErrorException of internal_error_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotAuthorizedException of not_authorized_exception
    | `ResourceConflictException of resource_conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : identity_pool) -> [])
      ~input_serializer:(fun (request : identity_pool) ->
        Json_serializers.identity_pool_to_yojson request)
      ~shape_name:"AWSCognitoIdentityService.UpdateIdentityPool" ~service
      ~output_deserializer:Json_deserializers.identity_pool_of_yojson ~error_deserializer

  let request context (request : identity_pool) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : identity_pool) =
    Smaws_Lib.Direct.call context operation request
end
