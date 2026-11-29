open Types
open Service_metadata

module CreateGroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.identitystore#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_group_request) -> [])
      ~input_serializer:(fun (request : create_group_request) ->
        Json_serializers.create_group_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.CreateGroup" ~service
      ~output_deserializer:Json_deserializers.create_group_response_of_yojson ~error_deserializer

  let request context (request : create_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGroupMembership = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.identitystore#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_group_membership_request) -> [])
      ~input_serializer:(fun (request : create_group_membership_request) ->
        Json_serializers.create_group_membership_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.CreateGroupMembership" ~service
      ~output_deserializer:Json_deserializers.create_group_membership_response_of_yojson
      ~error_deserializer

  let request context (request : create_group_membership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_group_membership_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.identitystore#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        Json_serializers.create_user_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.CreateUser" ~service
      ~output_deserializer:Json_deserializers.create_user_response_of_yojson ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_group_request) -> [])
      ~input_serializer:(fun (request : delete_group_request) ->
        Json_serializers.delete_group_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DeleteGroup" ~service
      ~output_deserializer:Json_deserializers.delete_group_response_of_yojson ~error_deserializer

  let request context (request : delete_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGroupMembership = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_group_membership_request) -> [])
      ~input_serializer:(fun (request : delete_group_membership_request) ->
        Json_serializers.delete_group_membership_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DeleteGroupMembership" ~service
      ~output_deserializer:Json_deserializers.delete_group_membership_response_of_yojson
      ~error_deserializer

  let request context (request : delete_group_membership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_group_membership_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DeleteUser" ~service
      ~output_deserializer:Json_deserializers.delete_user_response_of_yojson ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGroup = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_group_request) -> [])
      ~input_serializer:(fun (request : describe_group_request) ->
        Json_serializers.describe_group_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DescribeGroup" ~service
      ~output_deserializer:Json_deserializers.describe_group_response_of_yojson ~error_deserializer

  let request context (request : describe_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeGroupMembership = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_group_membership_request) -> [])
      ~input_serializer:(fun (request : describe_group_membership_request) ->
        Json_serializers.describe_group_membership_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DescribeGroupMembership" ~service
      ~output_deserializer:Json_deserializers.describe_group_membership_response_of_yojson
      ~error_deserializer

  let request context (request : describe_group_membership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_group_membership_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeUser = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_user_request) -> [])
      ~input_serializer:(fun (request : describe_user_request) ->
        Json_serializers.describe_user_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.DescribeUser" ~service
      ~output_deserializer:Json_deserializers.describe_user_response_of_yojson ~error_deserializer

  let request context (request : describe_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGroupId = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_group_id_request) -> [])
      ~input_serializer:(fun (request : get_group_id_request) ->
        Json_serializers.get_group_id_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.GetGroupId" ~service
      ~output_deserializer:Json_deserializers.get_group_id_response_of_yojson ~error_deserializer

  let request context (request : get_group_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_group_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGroupMembershipId = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_group_membership_id_request) -> [])
      ~input_serializer:(fun (request : get_group_membership_id_request) ->
        Json_serializers.get_group_membership_id_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.GetGroupMembershipId" ~service
      ~output_deserializer:Json_deserializers.get_group_membership_id_response_of_yojson
      ~error_deserializer

  let request context (request : get_group_membership_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_group_membership_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserId = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_id_request) -> [])
      ~input_serializer:(fun (request : get_user_id_request) ->
        Json_serializers.get_user_id_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.GetUserId" ~service
      ~output_deserializer:Json_deserializers.get_user_id_response_of_yojson ~error_deserializer

  let request context (request : get_user_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module IsMemberInGroups = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : is_member_in_groups_request) -> [])
      ~input_serializer:(fun (request : is_member_in_groups_request) ->
        Json_serializers.is_member_in_groups_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.IsMemberInGroups" ~service
      ~output_deserializer:Json_deserializers.is_member_in_groups_response_of_yojson
      ~error_deserializer

  let request context (request : is_member_in_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : is_member_in_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListGroupMemberships = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_group_memberships_request) -> [])
      ~input_serializer:(fun (request : list_group_memberships_request) ->
        Json_serializers.list_group_memberships_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.ListGroupMemberships" ~service
      ~output_deserializer:Json_deserializers.list_group_memberships_response_of_yojson
      ~error_deserializer

  let request context (request : list_group_memberships_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_group_memberships_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_group_memberships_request) (output : list_group_memberships_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_group_memberships_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_group_memberships_response) =
    match Some output.group_memberships with Some items -> items | None -> []
end

module ListGroupMembershipsForMember = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_group_memberships_for_member_request) -> [])
      ~input_serializer:(fun (request : list_group_memberships_for_member_request) ->
        Json_serializers.list_group_memberships_for_member_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.ListGroupMembershipsForMember" ~service
      ~output_deserializer:Json_deserializers.list_group_memberships_for_member_response_of_yojson
      ~error_deserializer

  let request context (request : list_group_memberships_for_member_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_group_memberships_for_member_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_group_memberships_for_member_request)
          (output : list_group_memberships_for_member_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_group_memberships_for_member_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_group_memberships_for_member_response) =
    match Some output.group_memberships with Some items -> items | None -> []
end

module ListGroups = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_groups_request) -> [])
      ~input_serializer:(fun (request : list_groups_request) ->
        Json_serializers.list_groups_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.ListGroups" ~service
      ~output_deserializer:Json_deserializers.list_groups_response_of_yojson ~error_deserializer

  let request context (request : list_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_request) (output : list_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_groups_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_groups_response) =
    match Some output.groups with Some items -> items | None -> []
end

module ListUsers = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        Json_serializers.list_users_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.ListUsers" ~service
      ~output_deserializer:Json_deserializers.list_users_response_of_yojson ~error_deserializer

  let request context (request : list_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_users_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_users_request) (output : list_users_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_users_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_users_response) =
    match Some output.users with Some items -> items | None -> []
end

module UpdateGroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.identitystore#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_group_request) -> [])
      ~input_serializer:(fun (request : update_group_request) ->
        Json_serializers.update_group_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.UpdateGroup" ~service
      ~output_deserializer:Json_deserializers.update_group_response_of_yojson ~error_deserializer

  let request context (request : update_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUser = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.identitystore#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.identitystore#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.identitystore#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.identitystore#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_request) -> [])
      ~input_serializer:(fun (request : update_user_request) ->
        Json_serializers.update_user_request_to_yojson request)
      ~shape_name:"AWSIdentityStore.UpdateUser" ~service
      ~output_deserializer:Json_deserializers.update_user_response_of_yojson ~error_deserializer

  let request context (request : update_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_request) =
    Smaws_Lib.Direct.call context operation request
end
