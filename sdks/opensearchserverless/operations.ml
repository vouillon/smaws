open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception
    | `OcuLimitExceededException of ocu_limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.opensearchserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.opensearchserverless#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.opensearchserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.opensearchserverless#ValidationException"
    | `OcuLimitExceededException _ -> "com.amazonaws.opensearchserverless#OcuLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.opensearchserverless#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "OcuLimitExceededException" ->
          `OcuLimitExceededException
            (Json_deserializers.ocu_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateAccessPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_access_policy_request) -> [])
      ~input_serializer:(fun (request : create_access_policy_request) ->
        Json_serializers.create_access_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateAccessPolicy" ~service
      ~output_deserializer:Json_deserializers.create_access_policy_response_of_yojson
      ~error_deserializer

  let request context (request : create_access_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_access_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCollection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `OcuLimitExceededException of ocu_limit_exceeded_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_collection_request) -> [])
      ~input_serializer:(fun (request : create_collection_request) ->
        Json_serializers.create_collection_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateCollection" ~service
      ~output_deserializer:Json_deserializers.create_collection_response_of_yojson
      ~error_deserializer

  let request context (request : create_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCollectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_collection_group_request) -> [])
      ~input_serializer:(fun (request : create_collection_group_request) ->
        Json_serializers.create_collection_group_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateCollectionGroup" ~service
      ~output_deserializer:Json_deserializers.create_collection_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_collection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_collection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIndex = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_index_request) -> [])
      ~input_serializer:(fun (request : create_index_request) ->
        Json_serializers.create_index_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateIndex" ~service
      ~output_deserializer:Json_deserializers.create_index_response_of_yojson ~error_deserializer

  let request context (request : create_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecurityConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_security_config_request) -> [])
      ~input_serializer:(fun (request : create_security_config_request) ->
        Json_serializers.create_security_config_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateSecurityConfig" ~service
      ~output_deserializer:Json_deserializers.create_security_config_response_of_yojson
      ~error_deserializer

  let request context (request : create_security_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_security_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_vpc_endpoint_request) ->
        Json_serializers.create_vpc_endpoint_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateVpcEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_vpc_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccessPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_access_policy_request) -> [])
      ~input_serializer:(fun (request : delete_access_policy_request) ->
        Json_serializers.delete_access_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteAccessPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_access_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_access_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_access_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCollection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_collection_request) -> [])
      ~input_serializer:(fun (request : delete_collection_request) ->
        Json_serializers.delete_collection_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteCollection" ~service
      ~output_deserializer:Json_deserializers.delete_collection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCollectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_collection_group_request) -> [])
      ~input_serializer:(fun (request : delete_collection_group_request) ->
        Json_serializers.delete_collection_group_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteCollectionGroup" ~service
      ~output_deserializer:Json_deserializers.delete_collection_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_collection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_collection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIndex = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_index_request) -> [])
      ~input_serializer:(fun (request : delete_index_request) ->
        Json_serializers.delete_index_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteIndex" ~service
      ~output_deserializer:Json_deserializers.delete_index_response_of_yojson ~error_deserializer

  let request context (request : delete_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLifecyclePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : delete_lifecycle_policy_request) ->
        Json_serializers.delete_lifecycle_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecurityConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_security_config_request) -> [])
      ~input_serializer:(fun (request : delete_security_config_request) ->
        Json_serializers.delete_security_config_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteSecurityConfig" ~service
      ~output_deserializer:Json_deserializers.delete_security_config_response_of_yojson
      ~error_deserializer

  let request context (request : delete_security_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_security_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecurityPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_security_policy_request) -> [])
      ~input_serializer:(fun (request : delete_security_policy_request) ->
        Json_serializers.delete_security_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteSecurityPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_security_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_security_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_security_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_endpoint_request) ->
        Json_serializers.delete_vpc_endpoint_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.DeleteVpcEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccessPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_access_policy_request) -> [])
      ~input_serializer:(fun (request : get_access_policy_request) ->
        Json_serializers.get_access_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetAccessPolicy" ~service
      ~output_deserializer:Json_deserializers.get_access_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_access_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_access_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIndex = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_index_request) -> [])
      ~input_serializer:(fun (request : get_index_request) ->
        Json_serializers.get_index_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetIndex" ~service
      ~output_deserializer:Json_deserializers.get_index_response_of_yojson ~error_deserializer

  let request context (request : get_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSecurityConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_security_config_request) -> [])
      ~input_serializer:(fun (request : get_security_config_request) ->
        Json_serializers.get_security_config_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetSecurityConfig" ~service
      ~output_deserializer:Json_deserializers.get_security_config_response_of_yojson
      ~error_deserializer

  let request context (request : get_security_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_security_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSecurityPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_security_policy_request) -> [])
      ~input_serializer:(fun (request : get_security_policy_request) ->
        Json_serializers.get_security_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetSecurityPolicy" ~service
      ~output_deserializer:Json_deserializers.get_security_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_security_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_security_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccessPolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_access_policies_request) -> [])
      ~input_serializer:(fun (request : list_access_policies_request) ->
        Json_serializers.list_access_policies_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListAccessPolicies" ~service
      ~output_deserializer:Json_deserializers.list_access_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_access_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_access_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_access_policies_request) (output : list_access_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_access_policies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListCollectionGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_collection_groups_request) -> [])
      ~input_serializer:(fun (request : list_collection_groups_request) ->
        Json_serializers.list_collection_groups_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListCollectionGroups" ~service
      ~output_deserializer:Json_deserializers.list_collection_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_collection_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_collection_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_collection_groups_request) (output : list_collection_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_collection_groups_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListCollections = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_collections_request) -> [])
      ~input_serializer:(fun (request : list_collections_request) ->
        Json_serializers.list_collections_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListCollections" ~service
      ~output_deserializer:Json_deserializers.list_collections_response_of_yojson
      ~error_deserializer

  let request context (request : list_collections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_collections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_collections_request) (output : list_collections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_collections_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLifecyclePolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_lifecycle_policies_request) -> [])
      ~input_serializer:(fun (request : list_lifecycle_policies_request) ->
        Json_serializers.list_lifecycle_policies_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListLifecyclePolicies" ~service
      ~output_deserializer:Json_deserializers.list_lifecycle_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_lifecycle_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_lifecycle_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_lifecycle_policies_request)
          (output : list_lifecycle_policies_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_lifecycle_policies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListSecurityConfigs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_security_configs_request) -> [])
      ~input_serializer:(fun (request : list_security_configs_request) ->
        Json_serializers.list_security_configs_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListSecurityConfigs" ~service
      ~output_deserializer:Json_deserializers.list_security_configs_response_of_yojson
      ~error_deserializer

  let request context (request : list_security_configs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_security_configs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_security_configs_request) (output : list_security_configs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_security_configs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListSecurityPolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_security_policies_request) -> [])
      ~input_serializer:(fun (request : list_security_policies_request) ->
        Json_serializers.list_security_policies_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListSecurityPolicies" ~service
      ~output_deserializer:Json_deserializers.list_security_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_security_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_security_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_security_policies_request) (output : list_security_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_security_policies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListVpcEndpoints = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vpc_endpoints_request) -> [])
      ~input_serializer:(fun (request : list_vpc_endpoints_request) ->
        Json_serializers.list_vpc_endpoints_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.ListVpcEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_vpc_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : list_vpc_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vpc_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vpc_endpoints_request) (output : list_vpc_endpoints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vpc_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module BatchGetCollection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_collection_request) -> [])
      ~input_serializer:(fun (request : batch_get_collection_request) ->
        Json_serializers.batch_get_collection_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.BatchGetCollection" ~service
      ~output_deserializer:Json_deserializers.batch_get_collection_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetCollectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_collection_group_request) -> [])
      ~input_serializer:(fun (request : batch_get_collection_group_request) ->
        Json_serializers.batch_get_collection_group_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.BatchGetCollectionGroup" ~service
      ~output_deserializer:Json_deserializers.batch_get_collection_group_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_collection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_collection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetEffectiveLifecyclePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_effective_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : batch_get_effective_lifecycle_policy_request) ->
        Json_serializers.batch_get_effective_lifecycle_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.BatchGetEffectiveLifecyclePolicy" ~service
      ~output_deserializer:
        Json_deserializers.batch_get_effective_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_effective_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_effective_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetLifecyclePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : batch_get_lifecycle_policy_request) ->
        Json_serializers.batch_get_lifecycle_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.BatchGetLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.batch_get_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetVpcEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : batch_get_vpc_endpoint_request) ->
        Json_serializers.batch_get_vpc_endpoint_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.BatchGetVpcEndpoint" ~service
      ~output_deserializer:Json_deserializers.batch_get_vpc_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLifecyclePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : create_lifecycle_policy_request) ->
        Json_serializers.create_lifecycle_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.create_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : create_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecurityPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_security_policy_request) -> [])
      ~input_serializer:(fun (request : create_security_policy_request) ->
        Json_serializers.create_security_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.CreateSecurityPolicy" ~service
      ~output_deserializer:Json_deserializers.create_security_policy_response_of_yojson
      ~error_deserializer

  let request context (request : create_security_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_security_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_account_settings_request) -> [])
      ~input_serializer:(fun (request : get_account_settings_request) ->
        Json_serializers.get_account_settings_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetAccountSettings" ~service
      ~output_deserializer:Json_deserializers.get_account_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPoliciesStats = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerException of internal_server_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policies_stats_request) -> [])
      ~input_serializer:(fun (request : get_policies_stats_request) ->
        Json_serializers.get_policies_stats_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.GetPoliciesStats" ~service
      ~output_deserializer:Json_deserializers.get_policies_stats_response_of_yojson
      ~error_deserializer

  let request context (request : get_policies_stats_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policies_stats_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"OpenSearchServerless.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"OpenSearchServerless.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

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
      ~shape_name:"OpenSearchServerless.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccessPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_access_policy_request) -> [])
      ~input_serializer:(fun (request : update_access_policy_request) ->
        Json_serializers.update_access_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateAccessPolicy" ~service
      ~output_deserializer:Json_deserializers.update_access_policy_response_of_yojson
      ~error_deserializer

  let request context (request : update_access_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_access_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountSettings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_account_settings_request) -> [])
      ~input_serializer:(fun (request : update_account_settings_request) ->
        Json_serializers.update_account_settings_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateAccountSettings" ~service
      ~output_deserializer:Json_deserializers.update_account_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCollection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_collection_request) -> [])
      ~input_serializer:(fun (request : update_collection_request) ->
        Json_serializers.update_collection_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateCollection" ~service
      ~output_deserializer:Json_deserializers.update_collection_response_of_yojson
      ~error_deserializer

  let request context (request : update_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCollectionGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_collection_group_request) -> [])
      ~input_serializer:(fun (request : update_collection_group_request) ->
        Json_serializers.update_collection_group_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateCollectionGroup" ~service
      ~output_deserializer:Json_deserializers.update_collection_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_collection_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_collection_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIndex = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_index_request) -> [])
      ~input_serializer:(fun (request : update_index_request) ->
        Json_serializers.update_index_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateIndex" ~service
      ~output_deserializer:Json_deserializers.update_index_response_of_yojson ~error_deserializer

  let request context (request : update_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLifecyclePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : update_lifecycle_policy_request) ->
        Json_serializers.update_lifecycle_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.update_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : update_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSecurityConfig = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_security_config_request) -> [])
      ~input_serializer:(fun (request : update_security_config_request) ->
        Json_serializers.update_security_config_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateSecurityConfig" ~service
      ~output_deserializer:Json_deserializers.update_security_config_response_of_yojson
      ~error_deserializer

  let request context (request : update_security_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_security_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSecurityPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_security_policy_request) -> [])
      ~input_serializer:(fun (request : update_security_policy_request) ->
        Json_serializers.update_security_policy_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateSecurityPolicy" ~service
      ~output_deserializer:Json_deserializers.update_security_policy_response_of_yojson
      ~error_deserializer

  let request context (request : update_security_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_security_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVpcEndpoint = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : update_vpc_endpoint_request) ->
        Json_serializers.update_vpc_endpoint_request_to_yojson request)
      ~shape_name:"OpenSearchServerless.UpdateVpcEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_vpc_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : update_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end
