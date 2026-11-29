open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception
    | `EmptyUploadException of empty_upload_exception
    | `InvalidLayerException of invalid_layer_exception
    | `LayerAlreadyExistsException of layer_already_exists_exception
    | `LayerPartTooSmallException of layer_part_too_small_exception
    | `UploadNotFoundException of upload_not_found_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RepositoryAlreadyExistsException of repository_already_exists_exception
    | `TooManyTagsException of too_many_tags_exception
    | `RepositoryNotEmptyException of repository_not_empty_exception
    | `RepositoryPolicyNotFoundException of repository_policy_not_found_exception
    | `ImageNotFoundException of image_not_found_exception
    | `RepositoryCatalogDataNotFoundException of repository_catalog_data_not_found_exception
    | `ImageAlreadyExistsException of image_already_exists_exception
    | `ImageDigestDoesNotMatchException of image_digest_does_not_match_exception
    | `ImageTagAlreadyExistsException of image_tag_already_exists_exception
    | `LayersNotFoundException of layers_not_found_exception
    | `ReferencedImagesNotFoundException of referenced_images_not_found_exception
    | `InvalidLayerPartException of invalid_layer_part_exception ]

  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecrpublic#InvalidParameterException"
    | `RegistryNotFoundException _ -> "com.amazonaws.ecrpublic#RegistryNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecrpublic#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecrpublic#ServerException"
    | `UnsupportedCommandException _ -> "com.amazonaws.ecrpublic#UnsupportedCommandException"
    | `EmptyUploadException _ -> "com.amazonaws.ecrpublic#EmptyUploadException"
    | `InvalidLayerException _ -> "com.amazonaws.ecrpublic#InvalidLayerException"
    | `LayerAlreadyExistsException _ -> "com.amazonaws.ecrpublic#LayerAlreadyExistsException"
    | `LayerPartTooSmallException _ -> "com.amazonaws.ecrpublic#LayerPartTooSmallException"
    | `UploadNotFoundException _ -> "com.amazonaws.ecrpublic#UploadNotFoundException"
    | `InvalidTagParameterException _ -> "com.amazonaws.ecrpublic#InvalidTagParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecrpublic#LimitExceededException"
    | `RepositoryAlreadyExistsException _ ->
        "com.amazonaws.ecrpublic#RepositoryAlreadyExistsException"
    | `TooManyTagsException _ -> "com.amazonaws.ecrpublic#TooManyTagsException"
    | `RepositoryNotEmptyException _ -> "com.amazonaws.ecrpublic#RepositoryNotEmptyException"
    | `RepositoryPolicyNotFoundException _ ->
        "com.amazonaws.ecrpublic#RepositoryPolicyNotFoundException"
    | `ImageNotFoundException _ -> "com.amazonaws.ecrpublic#ImageNotFoundException"
    | `RepositoryCatalogDataNotFoundException _ ->
        "com.amazonaws.ecrpublic#RepositoryCatalogDataNotFoundException"
    | `ImageAlreadyExistsException _ -> "com.amazonaws.ecrpublic#ImageAlreadyExistsException"
    | `ImageDigestDoesNotMatchException _ ->
        "com.amazonaws.ecrpublic#ImageDigestDoesNotMatchException"
    | `ImageTagAlreadyExistsException _ -> "com.amazonaws.ecrpublic#ImageTagAlreadyExistsException"
    | `LayersNotFoundException _ -> "com.amazonaws.ecrpublic#LayersNotFoundException"
    | `ReferencedImagesNotFoundException _ ->
        "com.amazonaws.ecrpublic#ReferencedImagesNotFoundException"
    | `InvalidLayerPartException _ -> "com.amazonaws.ecrpublic#InvalidLayerPartException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RegistryNotFoundException" ->
          `RegistryNotFoundException
            (Json_deserializers.registry_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedCommandException" ->
          `UnsupportedCommandException
            (Json_deserializers.unsupported_command_exception_of_yojson tree path)
      | _, "EmptyUploadException" ->
          `EmptyUploadException (Json_deserializers.empty_upload_exception_of_yojson tree path)
      | _, "InvalidLayerException" ->
          `InvalidLayerException (Json_deserializers.invalid_layer_exception_of_yojson tree path)
      | _, "LayerAlreadyExistsException" ->
          `LayerAlreadyExistsException
            (Json_deserializers.layer_already_exists_exception_of_yojson tree path)
      | _, "LayerPartTooSmallException" ->
          `LayerPartTooSmallException
            (Json_deserializers.layer_part_too_small_exception_of_yojson tree path)
      | _, "UploadNotFoundException" ->
          `UploadNotFoundException
            (Json_deserializers.upload_not_found_exception_of_yojson tree path)
      | _, "InvalidTagParameterException" ->
          `InvalidTagParameterException
            (Json_deserializers.invalid_tag_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RepositoryAlreadyExistsException" ->
          `RepositoryAlreadyExistsException
            (Json_deserializers.repository_already_exists_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "RepositoryNotEmptyException" ->
          `RepositoryNotEmptyException
            (Json_deserializers.repository_not_empty_exception_of_yojson tree path)
      | _, "RepositoryPolicyNotFoundException" ->
          `RepositoryPolicyNotFoundException
            (Json_deserializers.repository_policy_not_found_exception_of_yojson tree path)
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "RepositoryCatalogDataNotFoundException" ->
          `RepositoryCatalogDataNotFoundException
            (Json_deserializers.repository_catalog_data_not_found_exception_of_yojson tree path)
      | _, "ImageAlreadyExistsException" ->
          `ImageAlreadyExistsException
            (Json_deserializers.image_already_exists_exception_of_yojson tree path)
      | _, "ImageDigestDoesNotMatchException" ->
          `ImageDigestDoesNotMatchException
            (Json_deserializers.image_digest_does_not_match_exception_of_yojson tree path)
      | _, "ImageTagAlreadyExistsException" ->
          `ImageTagAlreadyExistsException
            (Json_deserializers.image_tag_already_exists_exception_of_yojson tree path)
      | _, "LayersNotFoundException" ->
          `LayersNotFoundException
            (Json_deserializers.layers_not_found_exception_of_yojson tree path)
      | _, "ReferencedImagesNotFoundException" ->
          `ReferencedImagesNotFoundException
            (Json_deserializers.referenced_images_not_found_exception_of_yojson tree path)
      | _, "InvalidLayerPartException" ->
          `InvalidLayerPartException
            (Json_deserializers.invalid_layer_part_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module BatchCheckLayerAvailability = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_check_layer_availability_request) -> [])
      ~input_serializer:(fun (request : batch_check_layer_availability_request) ->
        Json_serializers.batch_check_layer_availability_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.BatchCheckLayerAvailability" ~service
      ~output_deserializer:Json_deserializers.batch_check_layer_availability_response_of_yojson
      ~error_deserializer

  let request context (request : batch_check_layer_availability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_check_layer_availability_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteImage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_image_request) -> [])
      ~input_serializer:(fun (request : batch_delete_image_request) ->
        Json_serializers.batch_delete_image_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.BatchDeleteImage" ~service
      ~output_deserializer:Json_deserializers.batch_delete_image_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CompleteLayerUpload = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `EmptyUploadException of empty_upload_exception
    | `InvalidLayerException of invalid_layer_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LayerAlreadyExistsException of layer_already_exists_exception
    | `LayerPartTooSmallException of layer_part_too_small_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception
    | `UploadNotFoundException of upload_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : complete_layer_upload_request) -> [])
      ~input_serializer:(fun (request : complete_layer_upload_request) ->
        Json_serializers.complete_layer_upload_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.CompleteLayerUpload" ~service
      ~output_deserializer:Json_deserializers.complete_layer_upload_response_of_yojson
      ~error_deserializer

  let request context (request : complete_layer_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : complete_layer_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRepository = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RepositoryAlreadyExistsException of repository_already_exists_exception
    | `ServerException of server_exception
    | `TooManyTagsException of too_many_tags_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_repository_request) -> [])
      ~input_serializer:(fun (request : create_repository_request) ->
        Json_serializers.create_repository_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.CreateRepository" ~service
      ~output_deserializer:Json_deserializers.create_repository_response_of_yojson
      ~error_deserializer

  let request context (request : create_repository_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_repository_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepository = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotEmptyException of repository_not_empty_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_request) -> [])
      ~input_serializer:(fun (request : delete_repository_request) ->
        Json_serializers.delete_repository_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DeleteRepository" ~service
      ~output_deserializer:Json_deserializers.delete_repository_response_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepositoryPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `RepositoryPolicyNotFoundException of repository_policy_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_policy_request) -> [])
      ~input_serializer:(fun (request : delete_repository_policy_request) ->
        Json_serializers.delete_repository_policy_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DeleteRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ImageNotFoundException of image_not_found_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_images_request) -> [])
      ~input_serializer:(fun (request : describe_images_request) ->
        Json_serializers.describe_images_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DescribeImages" ~service
      ~output_deserializer:Json_deserializers.describe_images_response_of_yojson ~error_deserializer

  let request context (request : describe_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_images_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_images_request) (output : describe_images_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_images_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_images_response) =
    match output.image_details with Some items -> items | None -> []
end

module DescribeImageTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_tags_request) -> [])
      ~input_serializer:(fun (request : describe_image_tags_request) ->
        Json_serializers.describe_image_tags_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DescribeImageTags" ~service
      ~output_deserializer:Json_deserializers.describe_image_tags_response_of_yojson
      ~error_deserializer

  let request context (request : describe_image_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_image_tags_request) (output : describe_image_tags_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_image_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_image_tags_response) =
    match output.image_tag_details with Some items -> items | None -> []
end

module DescribeRegistries = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_registries_request) -> [])
      ~input_serializer:(fun (request : describe_registries_request) ->
        Json_serializers.describe_registries_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DescribeRegistries" ~service
      ~output_deserializer:Json_deserializers.describe_registries_response_of_yojson
      ~error_deserializer

  let request context (request : describe_registries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_registries_request) (output : describe_registries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_registries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_registries_response) =
    match Some output.registries with Some items -> items | None -> []
end

module DescribeRepositories = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_repositories_request) -> [])
      ~input_serializer:(fun (request : describe_repositories_request) ->
        Json_serializers.describe_repositories_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.DescribeRepositories" ~service
      ~output_deserializer:Json_deserializers.describe_repositories_response_of_yojson
      ~error_deserializer

  let request context (request : describe_repositories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_repositories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_repositories_request) (output : describe_repositories_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_repositories_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_repositories_response) =
    match output.repositories with Some items -> items | None -> []
end

module GetAuthorizationToken = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_authorization_token_request) -> [])
      ~input_serializer:(fun (request : get_authorization_token_request) ->
        Json_serializers.get_authorization_token_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.GetAuthorizationToken" ~service
      ~output_deserializer:Json_deserializers.get_authorization_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_authorization_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_authorization_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegistryCatalogData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_registry_catalog_data_request) -> [])
      ~input_serializer:(fun (request : get_registry_catalog_data_request) ->
        Json_serializers.get_registry_catalog_data_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.GetRegistryCatalogData" ~service
      ~output_deserializer:Json_deserializers.get_registry_catalog_data_response_of_yojson
      ~error_deserializer

  let request context (request : get_registry_catalog_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_registry_catalog_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositoryCatalogData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryCatalogDataNotFoundException of repository_catalog_data_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_repository_catalog_data_request) -> [])
      ~input_serializer:(fun (request : get_repository_catalog_data_request) ->
        Json_serializers.get_repository_catalog_data_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.GetRepositoryCatalogData" ~service
      ~output_deserializer:Json_deserializers.get_repository_catalog_data_response_of_yojson
      ~error_deserializer

  let request context (request : get_repository_catalog_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_catalog_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositoryPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `RepositoryPolicyNotFoundException of repository_policy_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_repository_policy_request) -> [])
      ~input_serializer:(fun (request : get_repository_policy_request) ->
        Json_serializers.get_repository_policy_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.GetRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.get_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module InitiateLayerUpload = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : initiate_layer_upload_request) -> [])
      ~input_serializer:(fun (request : initiate_layer_upload_request) ->
        Json_serializers.initiate_layer_upload_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.InitiateLayerUpload" ~service
      ~output_deserializer:Json_deserializers.initiate_layer_upload_response_of_yojson
      ~error_deserializer

  let request context (request : initiate_layer_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : initiate_layer_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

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
      ~shape_name:"SpencerFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutImage = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ImageAlreadyExistsException of image_already_exists_exception
    | `ImageDigestDoesNotMatchException of image_digest_does_not_match_exception
    | `ImageTagAlreadyExistsException of image_tag_already_exists_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LayersNotFoundException of layers_not_found_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ReferencedImagesNotFoundException of referenced_images_not_found_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_image_request) -> [])
      ~input_serializer:(fun (request : put_image_request) ->
        Json_serializers.put_image_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.PutImage" ~service
      ~output_deserializer:Json_deserializers.put_image_response_of_yojson ~error_deserializer

  let request context (request : put_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRegistryCatalogData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_registry_catalog_data_request) -> [])
      ~input_serializer:(fun (request : put_registry_catalog_data_request) ->
        Json_serializers.put_registry_catalog_data_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.PutRegistryCatalogData" ~service
      ~output_deserializer:Json_deserializers.put_registry_catalog_data_response_of_yojson
      ~error_deserializer

  let request context (request : put_registry_catalog_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_registry_catalog_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRepositoryCatalogData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_repository_catalog_data_request) -> [])
      ~input_serializer:(fun (request : put_repository_catalog_data_request) ->
        Json_serializers.put_repository_catalog_data_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.PutRepositoryCatalogData" ~service
      ~output_deserializer:Json_deserializers.put_repository_catalog_data_response_of_yojson
      ~error_deserializer

  let request context (request : put_repository_catalog_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_repository_catalog_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetRepositoryPolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_repository_policy_request) -> [])
      ~input_serializer:(fun (request : set_repository_policy_request) ->
        Json_serializers.set_repository_policy_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.SetRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.set_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : set_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `TooManyTagsException of too_many_tags_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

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
      ~shape_name:"SpencerFrontendService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidTagParameterException of invalid_tag_parameter_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `TooManyTagsException of too_many_tags_exception
    | `UnsupportedCommandException of unsupported_command_exception ]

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
      ~shape_name:"SpencerFrontendService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadLayerPart = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLayerPartException of invalid_layer_part_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `RegistryNotFoundException of registry_not_found_exception
    | `RepositoryNotFoundException of repository_not_found_exception
    | `ServerException of server_exception
    | `UnsupportedCommandException of unsupported_command_exception
    | `UploadNotFoundException of upload_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : upload_layer_part_request) -> [])
      ~input_serializer:(fun (request : upload_layer_part_request) ->
        Json_serializers.upload_layer_part_request_to_yojson request)
      ~shape_name:"SpencerFrontendService.UploadLayerPart" ~service
      ~output_deserializer:Json_deserializers.upload_layer_part_response_of_yojson
      ~error_deserializer

  let request context (request : upload_layer_part_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_layer_part_request) =
    Smaws_Lib.Direct.call context operation request
end
