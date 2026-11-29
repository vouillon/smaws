open Types
open Service_metadata

module BatchCheckLayerAvailability = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_check_layer_availability_request) -> [])
      ~input_serializer:(fun (request : batch_check_layer_availability_request) ->
        Json_serializers.batch_check_layer_availability_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.BatchCheckLayerAvailability" ~service
      ~output_deserializer:Json_deserializers.batch_check_layer_availability_response_of_yojson
      ~error_deserializer

  let request context (request : batch_check_layer_availability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_check_layer_availability_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteImage = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_image_request) -> [])
      ~input_serializer:(fun (request : batch_delete_image_request) ->
        Json_serializers.batch_delete_image_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.BatchDeleteImage" ~service
      ~output_deserializer:Json_deserializers.batch_delete_image_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetImage = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnableToGetUpstreamImageException _ -> "com.amazonaws.ecr#UnableToGetUpstreamImageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnableToGetUpstreamImageException" ->
          `UnableToGetUpstreamImageException
            (Json_deserializers.unable_to_get_upstream_image_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_image_request) -> [])
      ~input_serializer:(fun (request : batch_get_image_request) ->
        Json_serializers.batch_get_image_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.BatchGetImage" ~service
      ~output_deserializer:Json_deserializers.batch_get_image_response_of_yojson ~error_deserializer

  let request context (request : batch_get_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetRepositoryScanningConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_repository_scanning_configuration_request) -> [])
      ~input_serializer:(fun (request : batch_get_repository_scanning_configuration_request) ->
        Json_serializers.batch_get_repository_scanning_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.BatchGetRepositoryScanningConfiguration"
      ~service
      ~output_deserializer:
        Json_deserializers.batch_get_repository_scanning_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_repository_scanning_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_repository_scanning_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CompleteLayerUpload = struct
  let error_to_string = function
    | `EmptyUploadException _ -> "com.amazonaws.ecr#EmptyUploadException"
    | `InvalidLayerException _ -> "com.amazonaws.ecr#InvalidLayerException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `LayerAlreadyExistsException _ -> "com.amazonaws.ecr#LayerAlreadyExistsException"
    | `LayerPartTooSmallException _ -> "com.amazonaws.ecr#LayerPartTooSmallException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UploadNotFoundException _ -> "com.amazonaws.ecr#UploadNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EmptyUploadException" ->
          `EmptyUploadException (Json_deserializers.empty_upload_exception_of_yojson tree path)
      | _, "InvalidLayerException" ->
          `InvalidLayerException (Json_deserializers.invalid_layer_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "LayerAlreadyExistsException" ->
          `LayerAlreadyExistsException
            (Json_deserializers.layer_already_exists_exception_of_yojson tree path)
      | _, "LayerPartTooSmallException" ->
          `LayerPartTooSmallException
            (Json_deserializers.layer_part_too_small_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UploadNotFoundException" ->
          `UploadNotFoundException
            (Json_deserializers.upload_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : complete_layer_upload_request) -> [])
      ~input_serializer:(fun (request : complete_layer_upload_request) ->
        Json_serializers.complete_layer_upload_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.CompleteLayerUpload" ~service
      ~output_deserializer:Json_deserializers.complete_layer_upload_response_of_yojson
      ~error_deserializer

  let request context (request : complete_layer_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : complete_layer_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePullThroughCacheRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `PullThroughCacheRuleAlreadyExistsException _ ->
        "com.amazonaws.ecr#PullThroughCacheRuleAlreadyExistsException"
    | `SecretNotFoundException _ -> "com.amazonaws.ecr#SecretNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnableToAccessSecretException _ -> "com.amazonaws.ecr#UnableToAccessSecretException"
    | `UnableToDecryptSecretValueException _ ->
        "com.amazonaws.ecr#UnableToDecryptSecretValueException"
    | `UnsupportedUpstreamRegistryException _ ->
        "com.amazonaws.ecr#UnsupportedUpstreamRegistryException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PullThroughCacheRuleAlreadyExistsException" ->
          `PullThroughCacheRuleAlreadyExistsException
            (Json_deserializers.pull_through_cache_rule_already_exists_exception_of_yojson tree path)
      | _, "SecretNotFoundException" ->
          `SecretNotFoundException
            (Json_deserializers.secret_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnableToAccessSecretException" ->
          `UnableToAccessSecretException
            (Json_deserializers.unable_to_access_secret_exception_of_yojson tree path)
      | _, "UnableToDecryptSecretValueException" ->
          `UnableToDecryptSecretValueException
            (Json_deserializers.unable_to_decrypt_secret_value_exception_of_yojson tree path)
      | _, "UnsupportedUpstreamRegistryException" ->
          `UnsupportedUpstreamRegistryException
            (Json_deserializers.unsupported_upstream_registry_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_pull_through_cache_rule_request) -> [])
      ~input_serializer:(fun (request : create_pull_through_cache_rule_request) ->
        Json_serializers.create_pull_through_cache_rule_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.CreatePullThroughCacheRule" ~service
      ~output_deserializer:Json_deserializers.create_pull_through_cache_rule_response_of_yojson
      ~error_deserializer

  let request context (request : create_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRepository = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `InvalidTagParameterException _ -> "com.amazonaws.ecr#InvalidTagParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `RepositoryAlreadyExistsException _ -> "com.amazonaws.ecr#RepositoryAlreadyExistsException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TooManyTagsException _ -> "com.amazonaws.ecr#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagParameterException" ->
          `InvalidTagParameterException
            (Json_deserializers.invalid_tag_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RepositoryAlreadyExistsException" ->
          `RepositoryAlreadyExistsException
            (Json_deserializers.repository_already_exists_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_repository_request) -> [])
      ~input_serializer:(fun (request : create_repository_request) ->
        Json_serializers.create_repository_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.CreateRepository" ~service
      ~output_deserializer:Json_deserializers.create_repository_response_of_yojson
      ~error_deserializer

  let request context (request : create_repository_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_repository_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRepositoryCreationTemplate = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TemplateAlreadyExistsException _ -> "com.amazonaws.ecr#TemplateAlreadyExistsException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TemplateAlreadyExistsException" ->
          `TemplateAlreadyExistsException
            (Json_deserializers.template_already_exists_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_repository_creation_template_request) -> [])
      ~input_serializer:(fun (request : create_repository_creation_template_request) ->
        Json_serializers.create_repository_creation_template_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.CreateRepositoryCreationTemplate" ~service
      ~output_deserializer:Json_deserializers.create_repository_creation_template_response_of_yojson
      ~error_deserializer

  let request context (request : create_repository_creation_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_repository_creation_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLifecyclePolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LifecyclePolicyNotFoundException _ -> "com.amazonaws.ecr#LifecyclePolicyNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LifecyclePolicyNotFoundException" ->
          `LifecyclePolicyNotFoundException
            (Json_deserializers.lifecycle_policy_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : delete_lifecycle_policy_request) ->
        Json_serializers.delete_lifecycle_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePullThroughCacheRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `PullThroughCacheRuleNotFoundException _ ->
        "com.amazonaws.ecr#PullThroughCacheRuleNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PullThroughCacheRuleNotFoundException" ->
          `PullThroughCacheRuleNotFoundException
            (Json_deserializers.pull_through_cache_rule_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_pull_through_cache_rule_request) -> [])
      ~input_serializer:(fun (request : delete_pull_through_cache_rule_request) ->
        Json_serializers.delete_pull_through_cache_rule_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeletePullThroughCacheRule" ~service
      ~output_deserializer:Json_deserializers.delete_pull_through_cache_rule_response_of_yojson
      ~error_deserializer

  let request context (request : delete_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegistryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RegistryPolicyNotFoundException _ -> "com.amazonaws.ecr#RegistryPolicyNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RegistryPolicyNotFoundException" ->
          `RegistryPolicyNotFoundException
            (Json_deserializers.registry_policy_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_registry_policy_request) -> [])
      ~input_serializer:(fun (request : delete_registry_policy_request) ->
        Json_serializers.delete_registry_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteRegistryPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_registry_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_registry_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_registry_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepository = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `RepositoryNotEmptyException _ -> "com.amazonaws.ecr#RepositoryNotEmptyException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "RepositoryNotEmptyException" ->
          `RepositoryNotEmptyException
            (Json_deserializers.repository_not_empty_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_request) -> [])
      ~input_serializer:(fun (request : delete_repository_request) ->
        Json_serializers.delete_repository_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteRepository" ~service
      ~output_deserializer:Json_deserializers.delete_repository_response_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepositoryCreationTemplate = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TemplateNotFoundException _ -> "com.amazonaws.ecr#TemplateNotFoundException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TemplateNotFoundException" ->
          `TemplateNotFoundException
            (Json_deserializers.template_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_creation_template_request) -> [])
      ~input_serializer:(fun (request : delete_repository_creation_template_request) ->
        Json_serializers.delete_repository_creation_template_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteRepositoryCreationTemplate" ~service
      ~output_deserializer:Json_deserializers.delete_repository_creation_template_response_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_creation_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_creation_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepositoryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `RepositoryPolicyNotFoundException _ -> "com.amazonaws.ecr#RepositoryPolicyNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "RepositoryPolicyNotFoundException" ->
          `RepositoryPolicyNotFoundException
            (Json_deserializers.repository_policy_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_policy_request) -> [])
      ~input_serializer:(fun (request : delete_repository_policy_request) ->
        Json_serializers.delete_repository_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSigningConfiguration = struct
  let error_to_string = function
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `SigningConfigurationNotFoundException _ ->
        "com.amazonaws.ecr#SigningConfigurationNotFoundException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "SigningConfigurationNotFoundException" ->
          `SigningConfigurationNotFoundException
            (Json_deserializers.signing_configuration_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_signing_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_signing_configuration_request) ->
        Json_serializers.delete_signing_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeleteSigningConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_signing_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_signing_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_signing_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterPullTimeUpdateExclusion = struct
  let error_to_string = function
    | `ExclusionNotFoundException _ -> "com.amazonaws.ecr#ExclusionNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExclusionNotFoundException" ->
          `ExclusionNotFoundException
            (Json_deserializers.exclusion_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_pull_time_update_exclusion_request) -> [])
      ~input_serializer:(fun (request : deregister_pull_time_update_exclusion_request) ->
        Json_serializers.deregister_pull_time_update_exclusion_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DeregisterPullTimeUpdateExclusion" ~service
      ~output_deserializer:
        Json_deserializers.deregister_pull_time_update_exclusion_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_pull_time_update_exclusion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_pull_time_update_exclusion_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageReplicationStatus = struct
  let error_to_string = function
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_replication_status_request) -> [])
      ~input_serializer:(fun (request : describe_image_replication_status_request) ->
        Json_serializers.describe_image_replication_status_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeImageReplicationStatus" ~service
      ~output_deserializer:Json_deserializers.describe_image_replication_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_image_replication_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_replication_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageScanFindings = struct
  let error_to_string = function
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ScanNotFoundException _ -> "com.amazonaws.ecr#ScanNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ScanNotFoundException" ->
          `ScanNotFoundException (Json_deserializers.scan_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_scan_findings_request) -> [])
      ~input_serializer:(fun (request : describe_image_scan_findings_request) ->
        Json_serializers.describe_image_scan_findings_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeImageScanFindings" ~service
      ~output_deserializer:Json_deserializers.describe_image_scan_findings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_image_scan_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_scan_findings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_image_scan_findings_request)
          (output : describe_image_scan_findings_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_image_scan_findings_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeImageSigningStatus = struct
  let error_to_string = function
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_image_signing_status_request) -> [])
      ~input_serializer:(fun (request : describe_image_signing_status_request) ->
        Json_serializers.describe_image_signing_status_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeImageSigningStatus" ~service
      ~output_deserializer:Json_deserializers.describe_image_signing_status_response_of_yojson
      ~error_deserializer

  let request context (request : describe_image_signing_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_signing_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImages = struct
  let error_to_string = function
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_images_request) -> [])
      ~input_serializer:(fun (request : describe_images_request) ->
        Json_serializers.describe_images_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeImages" ~service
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

module DescribePullThroughCacheRules = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `PullThroughCacheRuleNotFoundException _ ->
        "com.amazonaws.ecr#PullThroughCacheRuleNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PullThroughCacheRuleNotFoundException" ->
          `PullThroughCacheRuleNotFoundException
            (Json_deserializers.pull_through_cache_rule_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pull_through_cache_rules_request) -> [])
      ~input_serializer:(fun (request : describe_pull_through_cache_rules_request) ->
        Json_serializers.describe_pull_through_cache_rules_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribePullThroughCacheRules" ~service
      ~output_deserializer:Json_deserializers.describe_pull_through_cache_rules_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pull_through_cache_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pull_through_cache_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_pull_through_cache_rules_request)
          (output : describe_pull_through_cache_rules_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_pull_through_cache_rules_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_pull_through_cache_rules_response) =
    match output.pull_through_cache_rules with Some items -> items | None -> []
end

module DescribeRegistry = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_registry_request) -> [])
      ~input_serializer:(fun (request : describe_registry_request) ->
        Json_serializers.describe_registry_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeRegistry" ~service
      ~output_deserializer:Json_deserializers.describe_registry_response_of_yojson
      ~error_deserializer

  let request context (request : describe_registry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_registry_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRepositories = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_repositories_request) -> [])
      ~input_serializer:(fun (request : describe_repositories_request) ->
        Json_serializers.describe_repositories_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeRepositories" ~service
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

module DescribeRepositoryCreationTemplates = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_repository_creation_templates_request) -> [])
      ~input_serializer:(fun (request : describe_repository_creation_templates_request) ->
        Json_serializers.describe_repository_creation_templates_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.DescribeRepositoryCreationTemplates"
      ~service
      ~output_deserializer:
        Json_deserializers.describe_repository_creation_templates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_repository_creation_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_repository_creation_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_repository_creation_templates_request)
          (output : describe_repository_creation_templates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_repository_creation_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_repository_creation_templates_response) =
    match output.repository_creation_templates with Some items -> items | None -> []
end

module GetAccountSetting = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_account_setting_request) -> [])
      ~input_serializer:(fun (request : get_account_setting_request) ->
        Json_serializers.get_account_setting_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetAccountSetting" ~service
      ~output_deserializer:Json_deserializers.get_account_setting_response_of_yojson
      ~error_deserializer

  let request context (request : get_account_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAuthorizationToken = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_authorization_token_request) -> [])
      ~input_serializer:(fun (request : get_authorization_token_request) ->
        Json_serializers.get_authorization_token_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetAuthorizationToken" ~service
      ~output_deserializer:Json_deserializers.get_authorization_token_response_of_yojson
      ~error_deserializer

  let request context (request : get_authorization_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_authorization_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDownloadUrlForLayer = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LayerInaccessibleException _ -> "com.amazonaws.ecr#LayerInaccessibleException"
    | `LayersNotFoundException _ -> "com.amazonaws.ecr#LayersNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnableToGetUpstreamLayerException _ -> "com.amazonaws.ecr#UnableToGetUpstreamLayerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LayerInaccessibleException" ->
          `LayerInaccessibleException
            (Json_deserializers.layer_inaccessible_exception_of_yojson tree path)
      | _, "LayersNotFoundException" ->
          `LayersNotFoundException
            (Json_deserializers.layers_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnableToGetUpstreamLayerException" ->
          `UnableToGetUpstreamLayerException
            (Json_deserializers.unable_to_get_upstream_layer_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_download_url_for_layer_request) -> [])
      ~input_serializer:(fun (request : get_download_url_for_layer_request) ->
        Json_serializers.get_download_url_for_layer_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetDownloadUrlForLayer" ~service
      ~output_deserializer:Json_deserializers.get_download_url_for_layer_response_of_yojson
      ~error_deserializer

  let request context (request : get_download_url_for_layer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_download_url_for_layer_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLifecyclePolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LifecyclePolicyNotFoundException _ -> "com.amazonaws.ecr#LifecyclePolicyNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LifecyclePolicyNotFoundException" ->
          `LifecyclePolicyNotFoundException
            (Json_deserializers.lifecycle_policy_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : get_lifecycle_policy_request) ->
        Json_serializers.get_lifecycle_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.get_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLifecyclePolicyPreview = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LifecyclePolicyPreviewNotFoundException _ ->
        "com.amazonaws.ecr#LifecyclePolicyPreviewNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LifecyclePolicyPreviewNotFoundException" ->
          `LifecyclePolicyPreviewNotFoundException
            (Json_deserializers.lifecycle_policy_preview_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_lifecycle_policy_preview_request) -> [])
      ~input_serializer:(fun (request : get_lifecycle_policy_preview_request) ->
        Json_serializers.get_lifecycle_policy_preview_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetLifecyclePolicyPreview" ~service
      ~output_deserializer:Json_deserializers.get_lifecycle_policy_preview_response_of_yojson
      ~error_deserializer

  let request context (request : get_lifecycle_policy_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lifecycle_policy_preview_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_lifecycle_policy_preview_request)
          (output : get_lifecycle_policy_preview_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_lifecycle_policy_preview_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_lifecycle_policy_preview_response) =
    match output.preview_results with Some items -> items | None -> []
end

module GetRegistryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RegistryPolicyNotFoundException _ -> "com.amazonaws.ecr#RegistryPolicyNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RegistryPolicyNotFoundException" ->
          `RegistryPolicyNotFoundException
            (Json_deserializers.registry_policy_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_registry_policy_request) -> [])
      ~input_serializer:(fun (request : get_registry_policy_request) ->
        Json_serializers.get_registry_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetRegistryPolicy" ~service
      ~output_deserializer:Json_deserializers.get_registry_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_registry_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_registry_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegistryScanningConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_registry_scanning_configuration_request) -> [])
      ~input_serializer:(fun (request : get_registry_scanning_configuration_request) ->
        Json_serializers.get_registry_scanning_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetRegistryScanningConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_registry_scanning_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_registry_scanning_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_registry_scanning_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositoryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `RepositoryPolicyNotFoundException _ -> "com.amazonaws.ecr#RepositoryPolicyNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "RepositoryPolicyNotFoundException" ->
          `RepositoryPolicyNotFoundException
            (Json_deserializers.repository_policy_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_repository_policy_request) -> [])
      ~input_serializer:(fun (request : get_repository_policy_request) ->
        Json_serializers.get_repository_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.get_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSigningConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `SigningConfigurationNotFoundException _ ->
        "com.amazonaws.ecr#SigningConfigurationNotFoundException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "SigningConfigurationNotFoundException" ->
          `SigningConfigurationNotFoundException
            (Json_deserializers.signing_configuration_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_signing_configuration_request) -> [])
      ~input_serializer:(fun (request : get_signing_configuration_request) ->
        Json_serializers.get_signing_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.GetSigningConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_signing_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_signing_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_signing_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module InitiateLayerUpload = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : initiate_layer_upload_request) -> [])
      ~input_serializer:(fun (request : initiate_layer_upload_request) ->
        Json_serializers.initiate_layer_upload_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.InitiateLayerUpload" ~service
      ~output_deserializer:Json_deserializers.initiate_layer_upload_response_of_yojson
      ~error_deserializer

  let request context (request : initiate_layer_upload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : initiate_layer_upload_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListImageReferrers = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnableToListUpstreamImageReferrersException _ ->
        "com.amazonaws.ecr#UnableToListUpstreamImageReferrersException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnableToListUpstreamImageReferrersException" ->
          `UnableToListUpstreamImageReferrersException
            (Json_deserializers.unable_to_list_upstream_image_referrers_exception_of_yojson tree
               path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_image_referrers_request) -> [])
      ~input_serializer:(fun (request : list_image_referrers_request) ->
        Json_serializers.list_image_referrers_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.ListImageReferrers" ~service
      ~output_deserializer:Json_deserializers.list_image_referrers_response_of_yojson
      ~error_deserializer

  let request context (request : list_image_referrers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_image_referrers_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListImages = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_images_request) -> [])
      ~input_serializer:(fun (request : list_images_request) ->
        Json_serializers.list_images_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.ListImages" ~service
      ~output_deserializer:Json_deserializers.list_images_response_of_yojson ~error_deserializer

  let request context (request : list_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_images_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_images_request) (output : list_images_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_images_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_images_response) =
    match output.image_ids with Some items -> items | None -> []
end

module ListPullTimeUpdateExclusions = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pull_time_update_exclusions_request) -> [])
      ~input_serializer:(fun (request : list_pull_time_update_exclusions_request) ->
        Json_serializers.list_pull_time_update_exclusions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.ListPullTimeUpdateExclusions" ~service
      ~output_deserializer:Json_deserializers.list_pull_time_update_exclusions_response_of_yojson
      ~error_deserializer

  let request context (request : list_pull_time_update_exclusions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pull_time_update_exclusions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAccountSetting = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_account_setting_request) -> [])
      ~input_serializer:(fun (request : put_account_setting_request) ->
        Json_serializers.put_account_setting_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutAccountSetting" ~service
      ~output_deserializer:Json_deserializers.put_account_setting_response_of_yojson
      ~error_deserializer

  let request context (request : put_account_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_account_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutImage = struct
  let error_to_string = function
    | `ImageAlreadyExistsException _ -> "com.amazonaws.ecr#ImageAlreadyExistsException"
    | `ImageDigestDoesNotMatchException _ -> "com.amazonaws.ecr#ImageDigestDoesNotMatchException"
    | `ImageTagAlreadyExistsException _ -> "com.amazonaws.ecr#ImageTagAlreadyExistsException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `LayersNotFoundException _ -> "com.amazonaws.ecr#LayersNotFoundException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ReferencedImagesNotFoundException _ -> "com.amazonaws.ecr#ReferencedImagesNotFoundException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageAlreadyExistsException" ->
          `ImageAlreadyExistsException
            (Json_deserializers.image_already_exists_exception_of_yojson tree path)
      | _, "ImageDigestDoesNotMatchException" ->
          `ImageDigestDoesNotMatchException
            (Json_deserializers.image_digest_does_not_match_exception_of_yojson tree path)
      | _, "ImageTagAlreadyExistsException" ->
          `ImageTagAlreadyExistsException
            (Json_deserializers.image_tag_already_exists_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "LayersNotFoundException" ->
          `LayersNotFoundException
            (Json_deserializers.layers_not_found_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ReferencedImagesNotFoundException" ->
          `ReferencedImagesNotFoundException
            (Json_deserializers.referenced_images_not_found_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_image_request) -> [])
      ~input_serializer:(fun (request : put_image_request) ->
        Json_serializers.put_image_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutImage" ~service
      ~output_deserializer:Json_deserializers.put_image_response_of_yojson ~error_deserializer

  let request context (request : put_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutImageScanningConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_image_scanning_configuration_request) -> [])
      ~input_serializer:(fun (request : put_image_scanning_configuration_request) ->
        Json_serializers.put_image_scanning_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutImageScanningConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_image_scanning_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_image_scanning_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_image_scanning_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutImageTagMutability = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_image_tag_mutability_request) -> [])
      ~input_serializer:(fun (request : put_image_tag_mutability_request) ->
        Json_serializers.put_image_tag_mutability_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutImageTagMutability" ~service
      ~output_deserializer:Json_deserializers.put_image_tag_mutability_response_of_yojson
      ~error_deserializer

  let request context (request : put_image_tag_mutability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_image_tag_mutability_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLifecyclePolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_lifecycle_policy_request) -> [])
      ~input_serializer:(fun (request : put_lifecycle_policy_request) ->
        Json_serializers.put_lifecycle_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutLifecyclePolicy" ~service
      ~output_deserializer:Json_deserializers.put_lifecycle_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_lifecycle_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_lifecycle_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRegistryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_registry_policy_request) -> [])
      ~input_serializer:(fun (request : put_registry_policy_request) ->
        Json_serializers.put_registry_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutRegistryPolicy" ~service
      ~output_deserializer:Json_deserializers.put_registry_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_registry_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_registry_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRegistryScanningConfiguration = struct
  let error_to_string = function
    | `BlockedByOrganizationPolicyException _ ->
        "com.amazonaws.ecr#BlockedByOrganizationPolicyException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BlockedByOrganizationPolicyException" ->
          `BlockedByOrganizationPolicyException
            (Json_deserializers.blocked_by_organization_policy_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_registry_scanning_configuration_request) -> [])
      ~input_serializer:(fun (request : put_registry_scanning_configuration_request) ->
        Json_serializers.put_registry_scanning_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutRegistryScanningConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_registry_scanning_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_registry_scanning_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_registry_scanning_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutReplicationConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_replication_configuration_request) -> [])
      ~input_serializer:(fun (request : put_replication_configuration_request) ->
        Json_serializers.put_replication_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutReplicationConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_replication_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_replication_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_replication_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutSigningConfiguration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_signing_configuration_request) -> [])
      ~input_serializer:(fun (request : put_signing_configuration_request) ->
        Json_serializers.put_signing_configuration_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.PutSigningConfiguration" ~service
      ~output_deserializer:Json_deserializers.put_signing_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : put_signing_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_signing_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterPullTimeUpdateExclusion = struct
  let error_to_string = function
    | `ExclusionAlreadyExistsException _ -> "com.amazonaws.ecr#ExclusionAlreadyExistsException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExclusionAlreadyExistsException" ->
          `ExclusionAlreadyExistsException
            (Json_deserializers.exclusion_already_exists_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_pull_time_update_exclusion_request) -> [])
      ~input_serializer:(fun (request : register_pull_time_update_exclusion_request) ->
        Json_serializers.register_pull_time_update_exclusion_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.RegisterPullTimeUpdateExclusion" ~service
      ~output_deserializer:Json_deserializers.register_pull_time_update_exclusion_response_of_yojson
      ~error_deserializer

  let request context (request : register_pull_time_update_exclusion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_pull_time_update_exclusion_request) =
    Smaws_Lib.Direct.call context operation request
end

module SetRepositoryPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : set_repository_policy_request) -> [])
      ~input_serializer:(fun (request : set_repository_policy_request) ->
        Json_serializers.set_repository_policy_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.SetRepositoryPolicy" ~service
      ~output_deserializer:Json_deserializers.set_repository_policy_response_of_yojson
      ~error_deserializer

  let request context (request : set_repository_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_repository_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartImageScan = struct
  let error_to_string = function
    | `ImageArchivedException _ -> "com.amazonaws.ecr#ImageArchivedException"
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnsupportedImageTypeException _ -> "com.amazonaws.ecr#UnsupportedImageTypeException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageArchivedException" ->
          `ImageArchivedException (Json_deserializers.image_archived_exception_of_yojson tree path)
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedImageTypeException" ->
          `UnsupportedImageTypeException
            (Json_deserializers.unsupported_image_type_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_image_scan_request) -> [])
      ~input_serializer:(fun (request : start_image_scan_request) ->
        Json_serializers.start_image_scan_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.StartImageScan" ~service
      ~output_deserializer:Json_deserializers.start_image_scan_response_of_yojson
      ~error_deserializer

  let request context (request : start_image_scan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_image_scan_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartLifecyclePolicyPreview = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `LifecyclePolicyNotFoundException _ -> "com.amazonaws.ecr#LifecyclePolicyNotFoundException"
    | `LifecyclePolicyPreviewInProgressException _ ->
        "com.amazonaws.ecr#LifecyclePolicyPreviewInProgressException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LifecyclePolicyNotFoundException" ->
          `LifecyclePolicyNotFoundException
            (Json_deserializers.lifecycle_policy_not_found_exception_of_yojson tree path)
      | _, "LifecyclePolicyPreviewInProgressException" ->
          `LifecyclePolicyPreviewInProgressException
            (Json_deserializers.lifecycle_policy_preview_in_progress_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_lifecycle_policy_preview_request) -> [])
      ~input_serializer:(fun (request : start_lifecycle_policy_preview_request) ->
        Json_serializers.start_lifecycle_policy_preview_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.StartLifecyclePolicyPreview" ~service
      ~output_deserializer:Json_deserializers.start_lifecycle_policy_preview_response_of_yojson
      ~error_deserializer

  let request context (request : start_lifecycle_policy_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_lifecycle_policy_preview_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `InvalidTagParameterException _ -> "com.amazonaws.ecr#InvalidTagParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TooManyTagsException _ -> "com.amazonaws.ecr#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagParameterException" ->
          `InvalidTagParameterException
            (Json_deserializers.invalid_tag_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `InvalidTagParameterException _ -> "com.amazonaws.ecr#InvalidTagParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TooManyTagsException _ -> "com.amazonaws.ecr#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidTagParameterException" ->
          `InvalidTagParameterException
            (Json_deserializers.invalid_tag_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateImageStorageClass = struct
  let error_to_string = function
    | `ImageNotFoundException _ -> "com.amazonaws.ecr#ImageNotFoundException"
    | `ImageStorageClassUpdateNotSupportedException _ ->
        "com.amazonaws.ecr#ImageStorageClassUpdateNotSupportedException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ImageNotFoundException" ->
          `ImageNotFoundException (Json_deserializers.image_not_found_exception_of_yojson tree path)
      | _, "ImageStorageClassUpdateNotSupportedException" ->
          `ImageStorageClassUpdateNotSupportedException
            (Json_deserializers.image_storage_class_update_not_supported_exception_of_yojson tree
               path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_image_storage_class_request) -> [])
      ~input_serializer:(fun (request : update_image_storage_class_request) ->
        Json_serializers.update_image_storage_class_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.UpdateImageStorageClass" ~service
      ~output_deserializer:Json_deserializers.update_image_storage_class_response_of_yojson
      ~error_deserializer

  let request context (request : update_image_storage_class_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_image_storage_class_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePullThroughCacheRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `PullThroughCacheRuleNotFoundException _ ->
        "com.amazonaws.ecr#PullThroughCacheRuleNotFoundException"
    | `SecretNotFoundException _ -> "com.amazonaws.ecr#SecretNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UnableToAccessSecretException _ -> "com.amazonaws.ecr#UnableToAccessSecretException"
    | `UnableToDecryptSecretValueException _ ->
        "com.amazonaws.ecr#UnableToDecryptSecretValueException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PullThroughCacheRuleNotFoundException" ->
          `PullThroughCacheRuleNotFoundException
            (Json_deserializers.pull_through_cache_rule_not_found_exception_of_yojson tree path)
      | _, "SecretNotFoundException" ->
          `SecretNotFoundException
            (Json_deserializers.secret_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnableToAccessSecretException" ->
          `UnableToAccessSecretException
            (Json_deserializers.unable_to_access_secret_exception_of_yojson tree path)
      | _, "UnableToDecryptSecretValueException" ->
          `UnableToDecryptSecretValueException
            (Json_deserializers.unable_to_decrypt_secret_value_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_pull_through_cache_rule_request) -> [])
      ~input_serializer:(fun (request : update_pull_through_cache_rule_request) ->
        Json_serializers.update_pull_through_cache_rule_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.UpdatePullThroughCacheRule" ~service
      ~output_deserializer:Json_deserializers.update_pull_through_cache_rule_response_of_yojson
      ~error_deserializer

  let request context (request : update_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRepositoryCreationTemplate = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `TemplateNotFoundException _ -> "com.amazonaws.ecr#TemplateNotFoundException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TemplateNotFoundException" ->
          `TemplateNotFoundException
            (Json_deserializers.template_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_repository_creation_template_request) -> [])
      ~input_serializer:(fun (request : update_repository_creation_template_request) ->
        Json_serializers.update_repository_creation_template_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.UpdateRepositoryCreationTemplate" ~service
      ~output_deserializer:Json_deserializers.update_repository_creation_template_response_of_yojson
      ~error_deserializer

  let request context (request : update_repository_creation_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_repository_creation_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadLayerPart = struct
  let error_to_string = function
    | `InvalidLayerPartException _ -> "com.amazonaws.ecr#InvalidLayerPartException"
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `KmsException _ -> "com.amazonaws.ecr#KmsException"
    | `LimitExceededException _ -> "com.amazonaws.ecr#LimitExceededException"
    | `RepositoryNotFoundException _ -> "com.amazonaws.ecr#RepositoryNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `UploadNotFoundException _ -> "com.amazonaws.ecr#UploadNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidLayerPartException" ->
          `InvalidLayerPartException
            (Json_deserializers.invalid_layer_part_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "KmsException" -> `KmsException (Json_deserializers.kms_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RepositoryNotFoundException" ->
          `RepositoryNotFoundException
            (Json_deserializers.repository_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UploadNotFoundException" ->
          `UploadNotFoundException
            (Json_deserializers.upload_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : upload_layer_part_request) -> [])
      ~input_serializer:(fun (request : upload_layer_part_request) ->
        Json_serializers.upload_layer_part_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.UploadLayerPart" ~service
      ~output_deserializer:Json_deserializers.upload_layer_part_response_of_yojson
      ~error_deserializer

  let request context (request : upload_layer_part_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_layer_part_request) =
    Smaws_Lib.Direct.call context operation request
end

module ValidatePullThroughCacheRule = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.ecr#InvalidParameterException"
    | `PullThroughCacheRuleNotFoundException _ ->
        "com.amazonaws.ecr#PullThroughCacheRuleNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecr#ServerException"
    | `ValidationException _ -> "com.amazonaws.ecr#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PullThroughCacheRuleNotFoundException" ->
          `PullThroughCacheRuleNotFoundException
            (Json_deserializers.pull_through_cache_rule_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : validate_pull_through_cache_rule_request) -> [])
      ~input_serializer:(fun (request : validate_pull_through_cache_rule_request) ->
        Json_serializers.validate_pull_through_cache_rule_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerRegistry_V20150921.ValidatePullThroughCacheRule" ~service
      ~output_deserializer:Json_deserializers.validate_pull_through_cache_rule_response_of_yojson
      ~error_deserializer

  let request context (request : validate_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_pull_through_cache_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_image_scan_findings_response
      (x : describe_image_scan_findings_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "nextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "imageScanFindings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_image_scan_findings v)
            x.image_scan_findings );
        ( "imageScanStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_image_scan_status v)
            x.image_scan_status );
        ( "imageId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_image_identifier v) x.image_id );
        ( "repositoryName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.repository_name );
        ( "registryId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.registry_id );
      ]

  and jmespath_of_image_scan_findings (x : image_scan_findings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "enhancedFindings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_enhanced_image_scan_finding_list v)
            x.enhanced_findings );
        ( "findings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_image_scan_finding_list v)
            x.findings );
        ( "findingSeverityCounts",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_finding_severity_counts v)
            x.finding_severity_counts );
        ( "vulnerabilitySourceUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.vulnerability_source_updated_at );
        ( "imageScanCompletedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.image_scan_completed_at );
      ]

  and jmespath_of_enhanced_image_scan_finding_list (x : enhanced_image_scan_finding_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_enhanced_image_scan_finding v) x)

  and jmespath_of_enhanced_image_scan_finding (x : enhanced_image_scan_finding) =
    Smaws_Lib.Jmespath.Object
      [
        ( "exploitAvailable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.exploit_available );
        ( "fixAvailable",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.fix_available
        );
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ("type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("title", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.title);
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "severity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.severity );
        ( "scoreDetails",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_score_details v) x.score_details
        );
        ("score", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.score);
        ( "resources",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.resources );
        ( "remediation",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_remediation v) x.remediation );
        ( "packageVulnerabilityDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_package_vulnerability_details v)
            x.package_vulnerability_details );
        ( "lastObservedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_observed_at );
        ( "firstObservedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.first_observed_at );
        ( "findingArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.finding_arn );
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "awsAccountId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.aws_account_id
        );
      ]

  and jmespath_of_score_details (x : score_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "cvss",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cvss_score_details v) x.cvss );
      ]

  and jmespath_of_cvss_score_details (x : cvss_score_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ( "scoringVector",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.scoring_vector
        );
        ( "scoreSource",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.score_source
        );
        ("score", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.score);
        ( "adjustments",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cvss_score_adjustment_list v)
            x.adjustments );
      ]

  and jmespath_of_cvss_score_adjustment_list (x : cvss_score_adjustment_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cvss_score_adjustment v) x)

  and jmespath_of_cvss_score_adjustment (x : cvss_score_adjustment) =
    Smaws_Lib.Jmespath.Object
      [
        ( "reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
        ( "metric",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.metric );
      ]

  and jmespath_of_resource_list (x : resource_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource v) x)

  and jmespath_of_resource (x : resource) =
    Smaws_Lib.Jmespath.Object
      [
        ("type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ("id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
        ( "details",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_details v) x.details );
      ]

  and jmespath_of_tags (x : tags) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_resource_details (x : resource_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "awsEcrContainerImage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_aws_ecr_container_image_details v)
            x.aws_ecr_container_image );
      ]

  and jmespath_of_aws_ecr_container_image_details (x : aws_ecr_container_image_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "repositoryName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.repository_name );
        ( "registry",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.registry );
        ( "inUseCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.in_use_count );
        ( "lastInUseAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_in_use_at );
        ( "pushedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.pushed_at );
        ( "platform",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.platform );
        ( "imageTags",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_image_tags_list v) x.image_tags
        );
        ( "imageHash",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_hash );
        ( "author",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.author );
        ( "architecture",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.architecture
        );
      ]

  and jmespath_of_image_tags_list (x : image_tags_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_remediation (x : remediation) =
    Smaws_Lib.Jmespath.Object
      [
        ( "recommendation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_recommendation v)
            x.recommendation );
      ]

  and jmespath_of_recommendation (x : recommendation) =
    Smaws_Lib.Jmespath.Object
      [
        ("text", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.text);
        ("url", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.url);
      ]

  and jmespath_of_package_vulnerability_details (x : package_vulnerability_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "vulnerablePackages",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vulnerable_packages_list v)
            x.vulnerable_packages );
        ( "vulnerabilityId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vulnerability_id );
        ( "vendorUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.vendor_updated_at );
        ( "vendorSeverity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vendor_severity );
        ( "vendorCreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.vendor_created_at );
        ( "sourceUrl",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source_url );
        ( "source",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source );
        ( "relatedVulnerabilities",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_related_vulnerabilities_list v)
            x.related_vulnerabilities );
        ( "referenceUrls",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_reference_urls_list v)
            x.reference_urls );
        ("cvss", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cvss_score_list v) x.cvss);
      ]

  and jmespath_of_vulnerable_packages_list (x : vulnerable_packages_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_vulnerable_package v) x)

  and jmespath_of_vulnerable_package (x : vulnerable_package) =
    Smaws_Lib.Jmespath.Object
      [
        ( "fixedInVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.fixed_in_version );
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ( "sourceLayerHash",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_layer_hash );
        ( "release",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.release );
        ( "packageManager",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.package_manager );
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "filePath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.file_path );
        ( "epoch",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.epoch );
        ("arch", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arch);
      ]

  and jmespath_of_related_vulnerabilities_list (x : related_vulnerabilities_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_reference_urls_list (x : reference_urls_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_cvss_score_list (x : cvss_score_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cvss_score v) x)

  and jmespath_of_cvss_score (x : cvss_score) =
    Smaws_Lib.Jmespath.Object
      [
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ( "source",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source );
        ( "scoringVector",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.scoring_vector
        );
        ( "baseScore",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.base_score );
      ]

  and jmespath_of_image_scan_finding_list (x : image_scan_finding_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_image_scan_finding v) x)

  and jmespath_of_image_scan_finding (x : image_scan_finding) =
    Smaws_Lib.Jmespath.Object
      [
        ( "attributes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_attribute_list v) x.attributes );
        ( "severity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_finding_severity v) x.severity );
        ("uri", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.uri);
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_attribute_list (x : attribute_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_attribute v) x)

  and jmespath_of_attribute (x : attribute) =
    Smaws_Lib.Jmespath.Object
      [
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("key", Smaws_Lib.Jmespath.String x.key);
      ]

  and jmespath_of_finding_severity (x : finding_severity) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNDEFINED -> "UNDEFINED"
      | CRITICAL -> "CRITICAL"
      | HIGH -> "HIGH"
      | MEDIUM -> "MEDIUM"
      | LOW -> "LOW"
      | INFORMATIONAL -> "INFORMATIONAL"
      | Unknown_value v -> v)

  and jmespath_of_finding_severity_counts (x : finding_severity_counts) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (jmespath_of_finding_severity k),
             Smaws_Lib.Waiter.Convert.of_int v ))
         x)

  and jmespath_of_image_scan_status (x : image_scan_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ("status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_scan_status v) x.status);
      ]

  and jmespath_of_scan_status (x : scan_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | IMAGE_ARCHIVED -> "IMAGE_ARCHIVED"
      | LIMIT_EXCEEDED -> "LIMIT_EXCEEDED"
      | FINDINGS_UNAVAILABLE -> "FINDINGS_UNAVAILABLE"
      | SCAN_ELIGIBILITY_EXPIRED -> "SCAN_ELIGIBILITY_EXPIRED"
      | PENDING -> "PENDING"
      | ACTIVE -> "ACTIVE"
      | UNSUPPORTED_IMAGE -> "UNSUPPORTED_IMAGE"
      | FAILED -> "FAILED"
      | COMPLETE -> "COMPLETE"
      | IN_PROGRESS -> "IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_image_identifier (x : image_identifier) =
    Smaws_Lib.Jmespath.Object
      [
        ( "imageTag",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_tag );
        ( "imageDigest",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_digest
        );
      ]

  and jmespath_of_get_lifecycle_policy_preview_response (x : get_lifecycle_policy_preview_response)
      =
    Smaws_Lib.Jmespath.Object
      [
        ( "summary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_preview_summary v)
            x.summary );
        ( "previewResults",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_preview_result_list v)
            x.preview_results );
        ( "nextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_preview_status v)
            x.status );
        ( "lifecyclePolicyText",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.lifecycle_policy_text );
        ( "repositoryName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.repository_name );
        ( "registryId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.registry_id );
      ]

  and jmespath_of_lifecycle_policy_preview_summary (x : lifecycle_policy_preview_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "transitioningImageTotalCounts",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transitioning_image_total_counts v)
            x.transitioning_image_total_counts );
        ( "expiringImageTotalCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.expiring_image_total_count );
      ]

  and jmespath_of_transitioning_image_total_counts (x : transitioning_image_total_counts) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_transitioning_image_total_count v) x)

  and jmespath_of_transitioning_image_total_count (x : transitioning_image_total_count) =
    Smaws_Lib.Jmespath.Object
      [
        ( "imageTotalCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.image_total_count );
        ( "targetStorageClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_target_storage_class v)
            x.target_storage_class );
      ]

  and jmespath_of_lifecycle_policy_target_storage_class (x : lifecycle_policy_target_storage_class)
      =
    Smaws_Lib.Jmespath.String (match x with ARCHIVE -> "ARCHIVE" | Unknown_value v -> v)

  and jmespath_of_lifecycle_policy_preview_result_list (x : lifecycle_policy_preview_result_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_lifecycle_policy_preview_result v) x)

  and jmespath_of_lifecycle_policy_preview_result (x : lifecycle_policy_preview_result) =
    Smaws_Lib.Jmespath.Object
      [
        ( "storageClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_storage_class v)
            x.storage_class );
        ( "appliedRulePriority",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.applied_rule_priority );
        ( "action",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_rule_action v)
            x.action );
        ( "imagePushedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.image_pushed_at );
        ( "imageDigest",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_digest
        );
        ( "imageTags",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_image_tag_list v) x.image_tags );
      ]

  and jmespath_of_lifecycle_policy_storage_class (x : lifecycle_policy_storage_class) =
    Smaws_Lib.Jmespath.String
      (match x with STANDARD -> "STANDARD" | ARCHIVE -> "ARCHIVE" | Unknown_value v -> v)

  and jmespath_of_lifecycle_policy_rule_action (x : lifecycle_policy_rule_action) =
    Smaws_Lib.Jmespath.Object
      [
        ( "targetStorageClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_lifecycle_policy_target_storage_class v)
            x.target_storage_class );
        ( "type",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_image_action_type v) x.type_ );
      ]

  and jmespath_of_image_action_type (x : image_action_type) =
    Smaws_Lib.Jmespath.String
      (match x with TRANSITION -> "TRANSITION" | EXPIRE -> "EXPIRE" | Unknown_value v -> v)

  and jmespath_of_image_tag_list (x : image_tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_lifecycle_policy_preview_status (x : lifecycle_policy_preview_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | EXPIRED -> "EXPIRED"
      | COMPLETE -> "COMPLETE"
      | IN_PROGRESS -> "IN_PROGRESS"
      | Unknown_value v -> v)

  let image_scan_complete =
    {
      Smaws_Lib.Waiter.name = "ImageScanComplete";
      operation = DescribeImageScanFindings.operation;
      to_jmespath = jmespath_of_describe_image_scan_findings_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "imageScanStatus.status";
                  expected = "COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "imageScanStatus.status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_image_scan_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait image_scan_complete input

  let lifecycle_policy_preview_complete =
    {
      Smaws_Lib.Waiter.name = "LifecyclePolicyPreviewComplete";
      operation = GetLifecyclePolicyPreview.operation;
      to_jmespath = jmespath_of_get_lifecycle_policy_preview_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "status";
                  expected = "COMPLETE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_lifecycle_policy_preview_complete context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait lifecycle_policy_preview_complete input
end
