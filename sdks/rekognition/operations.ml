open Types
open Service_metadata

module AssociateFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.rekognition#ConflictException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_faces_request) -> [])
      ~input_serializer:(fun (request : associate_faces_request) ->
        Json_serializers.associate_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.AssociateFaces" ~service
      ~output_deserializer:Json_deserializers.associate_faces_response_of_yojson ~error_deserializer

  let request context (request : associate_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module CompareFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : compare_faces_request) -> [])
      ~input_serializer:(fun (request : compare_faces_request) ->
        Json_serializers.compare_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.CompareFaces" ~service
      ~output_deserializer:Json_deserializers.compare_faces_response_of_yojson ~error_deserializer

  let request context (request : compare_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : compare_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopyProjectVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : copy_project_version_request) -> [])
      ~input_serializer:(fun (request : copy_project_version_request) ->
        Json_serializers.copy_project_version_request_to_yojson request)
      ~shape_name:"RekognitionService.CopyProjectVersion" ~service
      ~output_deserializer:Json_deserializers.copy_project_version_response_of_yojson
      ~error_deserializer

  let request context (request : copy_project_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_project_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCollection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.rekognition#ResourceAlreadyExistsException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_collection_request) -> [])
      ~input_serializer:(fun (request : create_collection_request) ->
        Json_serializers.create_collection_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateCollection" ~service
      ~output_deserializer:Json_deserializers.create_collection_response_of_yojson
      ~error_deserializer

  let request context (request : create_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.rekognition#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_request) -> [])
      ~input_serializer:(fun (request : create_dataset_request) ->
        Json_serializers.create_dataset_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateDataset" ~service
      ~output_deserializer:Json_deserializers.create_dataset_response_of_yojson ~error_deserializer

  let request context (request : create_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFaceLivenessSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_face_liveness_session_request) -> [])
      ~input_serializer:(fun (request : create_face_liveness_session_request) ->
        Json_serializers.create_face_liveness_session_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateFaceLivenessSession" ~service
      ~output_deserializer:Json_deserializers.create_face_liveness_session_response_of_yojson
      ~error_deserializer

  let request context (request : create_face_liveness_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_face_liveness_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProject = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_project_request) -> [])
      ~input_serializer:(fun (request : create_project_request) ->
        Json_serializers.create_project_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateProject" ~service
      ~output_deserializer:Json_deserializers.create_project_response_of_yojson ~error_deserializer

  let request context (request : create_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProjectVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_project_version_request) -> [])
      ~input_serializer:(fun (request : create_project_version_request) ->
        Json_serializers.create_project_version_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateProjectVersion" ~service
      ~output_deserializer:Json_deserializers.create_project_version_response_of_yojson
      ~error_deserializer

  let request context (request : create_project_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_project_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_stream_processor_request) -> [])
      ~input_serializer:(fun (request : create_stream_processor_request) ->
        Json_serializers.create_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.create_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : create_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.rekognition#ConflictException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        Json_serializers.create_user_request_to_yojson request)
      ~shape_name:"RekognitionService.CreateUser" ~service
      ~output_deserializer:Json_deserializers.create_user_response_of_yojson ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCollection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_collection_request) -> [])
      ~input_serializer:(fun (request : delete_collection_request) ->
        Json_serializers.delete_collection_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteCollection" ~service
      ~output_deserializer:Json_deserializers.delete_collection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_dataset_request) -> [])
      ~input_serializer:(fun (request : delete_dataset_request) ->
        Json_serializers.delete_dataset_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteDataset" ~service
      ~output_deserializer:Json_deserializers.delete_dataset_response_of_yojson ~error_deserializer

  let request context (request : delete_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_faces_request) -> [])
      ~input_serializer:(fun (request : delete_faces_request) ->
        Json_serializers.delete_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteFaces" ~service
      ~output_deserializer:Json_deserializers.delete_faces_response_of_yojson ~error_deserializer

  let request context (request : delete_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProject = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_request) -> [])
      ~input_serializer:(fun (request : delete_project_request) ->
        Json_serializers.delete_project_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteProject" ~service
      ~output_deserializer:Json_deserializers.delete_project_response_of_yojson ~error_deserializer

  let request context (request : delete_project_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProjectPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidPolicyRevisionIdException _ ->
        "com.amazonaws.rekognition#InvalidPolicyRevisionIdException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidPolicyRevisionIdException" ->
          `InvalidPolicyRevisionIdException
            (Json_deserializers.invalid_policy_revision_id_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_policy_request) -> [])
      ~input_serializer:(fun (request : delete_project_policy_request) ->
        Json_serializers.delete_project_policy_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteProjectPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_project_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_project_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProjectVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_project_version_request) -> [])
      ~input_serializer:(fun (request : delete_project_version_request) ->
        Json_serializers.delete_project_version_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteProjectVersion" ~service
      ~output_deserializer:Json_deserializers.delete_project_version_response_of_yojson
      ~error_deserializer

  let request context (request : delete_project_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_project_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_stream_processor_request) -> [])
      ~input_serializer:(fun (request : delete_stream_processor_request) ->
        Json_serializers.delete_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.delete_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : delete_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.rekognition#ConflictException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"RekognitionService.DeleteUser" ~service
      ~output_deserializer:Json_deserializers.delete_user_response_of_yojson ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCollection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_collection_request) -> [])
      ~input_serializer:(fun (request : describe_collection_request) ->
        Json_serializers.describe_collection_request_to_yojson request)
      ~shape_name:"RekognitionService.DescribeCollection" ~service
      ~output_deserializer:Json_deserializers.describe_collection_response_of_yojson
      ~error_deserializer

  let request context (request : describe_collection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_collection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_request) ->
        Json_serializers.describe_dataset_request_to_yojson request)
      ~shape_name:"RekognitionService.DescribeDataset" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProjects = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_projects_request) -> [])
      ~input_serializer:(fun (request : describe_projects_request) ->
        Json_serializers.describe_projects_request_to_yojson request)
      ~shape_name:"RekognitionService.DescribeProjects" ~service
      ~output_deserializer:Json_deserializers.describe_projects_response_of_yojson
      ~error_deserializer

  let request context (request : describe_projects_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_projects_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_projects_request) (output : describe_projects_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_projects_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_projects_response) =
    match output.project_descriptions with Some items -> items | None -> []
end

module DescribeProjectVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_project_versions_request) -> [])
      ~input_serializer:(fun (request : describe_project_versions_request) ->
        Json_serializers.describe_project_versions_request_to_yojson request)
      ~shape_name:"RekognitionService.DescribeProjectVersions" ~service
      ~output_deserializer:Json_deserializers.describe_project_versions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_project_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_project_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_project_versions_request)
          (output : describe_project_versions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_project_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_project_versions_response) =
    match output.project_version_descriptions with Some items -> items | None -> []
end

module DescribeStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_stream_processor_request) -> [])
      ~input_serializer:(fun (request : describe_stream_processor_request) ->
        Json_serializers.describe_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.DescribeStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.describe_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : describe_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectCustomLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_custom_labels_request) -> [])
      ~input_serializer:(fun (request : detect_custom_labels_request) ->
        Json_serializers.detect_custom_labels_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectCustomLabels" ~service
      ~output_deserializer:Json_deserializers.detect_custom_labels_response_of_yojson
      ~error_deserializer

  let request context (request : detect_custom_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_custom_labels_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_faces_request) -> [])
      ~input_serializer:(fun (request : detect_faces_request) ->
        Json_serializers.detect_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectFaces" ~service
      ~output_deserializer:Json_deserializers.detect_faces_response_of_yojson ~error_deserializer

  let request context (request : detect_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_labels_request) -> [])
      ~input_serializer:(fun (request : detect_labels_request) ->
        Json_serializers.detect_labels_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectLabels" ~service
      ~output_deserializer:Json_deserializers.detect_labels_response_of_yojson ~error_deserializer

  let request context (request : detect_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_labels_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectModerationLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `HumanLoopQuotaExceededException _ ->
        "com.amazonaws.rekognition#HumanLoopQuotaExceededException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "HumanLoopQuotaExceededException" ->
          `HumanLoopQuotaExceededException
            (Json_deserializers.human_loop_quota_exceeded_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_moderation_labels_request) -> [])
      ~input_serializer:(fun (request : detect_moderation_labels_request) ->
        Json_serializers.detect_moderation_labels_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectModerationLabels" ~service
      ~output_deserializer:Json_deserializers.detect_moderation_labels_response_of_yojson
      ~error_deserializer

  let request context (request : detect_moderation_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_moderation_labels_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectProtectiveEquipment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_protective_equipment_request) -> [])
      ~input_serializer:(fun (request : detect_protective_equipment_request) ->
        Json_serializers.detect_protective_equipment_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectProtectiveEquipment" ~service
      ~output_deserializer:Json_deserializers.detect_protective_equipment_response_of_yojson
      ~error_deserializer

  let request context (request : detect_protective_equipment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_protective_equipment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectText = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_text_request) -> [])
      ~input_serializer:(fun (request : detect_text_request) ->
        Json_serializers.detect_text_request_to_yojson request)
      ~shape_name:"RekognitionService.DetectText" ~service
      ~output_deserializer:Json_deserializers.detect_text_response_of_yojson ~error_deserializer

  let request context (request : detect_text_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_text_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.rekognition#ConflictException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_faces_request) -> [])
      ~input_serializer:(fun (request : disassociate_faces_request) ->
        Json_serializers.disassociate_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.DisassociateFaces" ~service
      ~output_deserializer:Json_deserializers.disassociate_faces_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DistributeDatasetEntries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : distribute_dataset_entries_request) -> [])
      ~input_serializer:(fun (request : distribute_dataset_entries_request) ->
        Json_serializers.distribute_dataset_entries_request_to_yojson request)
      ~shape_name:"RekognitionService.DistributeDatasetEntries" ~service
      ~output_deserializer:Json_deserializers.distribute_dataset_entries_response_of_yojson
      ~error_deserializer

  let request context (request : distribute_dataset_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : distribute_dataset_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCelebrityInfo = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_celebrity_info_request) -> [])
      ~input_serializer:(fun (request : get_celebrity_info_request) ->
        Json_serializers.get_celebrity_info_request_to_yojson request)
      ~shape_name:"RekognitionService.GetCelebrityInfo" ~service
      ~output_deserializer:Json_deserializers.get_celebrity_info_response_of_yojson
      ~error_deserializer

  let request context (request : get_celebrity_info_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_celebrity_info_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCelebrityRecognition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_celebrity_recognition_request) -> [])
      ~input_serializer:(fun (request : get_celebrity_recognition_request) ->
        Json_serializers.get_celebrity_recognition_request_to_yojson request)
      ~shape_name:"RekognitionService.GetCelebrityRecognition" ~service
      ~output_deserializer:Json_deserializers.get_celebrity_recognition_response_of_yojson
      ~error_deserializer

  let request context (request : get_celebrity_recognition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_celebrity_recognition_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_celebrity_recognition_request)
          (output : get_celebrity_recognition_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_celebrity_recognition_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetContentModeration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_content_moderation_request) -> [])
      ~input_serializer:(fun (request : get_content_moderation_request) ->
        Json_serializers.get_content_moderation_request_to_yojson request)
      ~shape_name:"RekognitionService.GetContentModeration" ~service
      ~output_deserializer:Json_deserializers.get_content_moderation_response_of_yojson
      ~error_deserializer

  let request context (request : get_content_moderation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_content_moderation_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_content_moderation_request) (output : get_content_moderation_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_content_moderation_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetFaceDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_face_detection_request) -> [])
      ~input_serializer:(fun (request : get_face_detection_request) ->
        Json_serializers.get_face_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.GetFaceDetection" ~service
      ~output_deserializer:Json_deserializers.get_face_detection_response_of_yojson
      ~error_deserializer

  let request context (request : get_face_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_face_detection_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_face_detection_request) (output : get_face_detection_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_face_detection_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetFaceLivenessSessionResults = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `SessionNotFoundException _ -> "com.amazonaws.rekognition#SessionNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "SessionNotFoundException" ->
          `SessionNotFoundException
            (Json_deserializers.session_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_face_liveness_session_results_request) -> [])
      ~input_serializer:(fun (request : get_face_liveness_session_results_request) ->
        Json_serializers.get_face_liveness_session_results_request_to_yojson request)
      ~shape_name:"RekognitionService.GetFaceLivenessSessionResults" ~service
      ~output_deserializer:Json_deserializers.get_face_liveness_session_results_response_of_yojson
      ~error_deserializer

  let request context (request : get_face_liveness_session_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_face_liveness_session_results_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFaceSearch = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_face_search_request) -> [])
      ~input_serializer:(fun (request : get_face_search_request) ->
        Json_serializers.get_face_search_request_to_yojson request)
      ~shape_name:"RekognitionService.GetFaceSearch" ~service
      ~output_deserializer:Json_deserializers.get_face_search_response_of_yojson ~error_deserializer

  let request context (request : get_face_search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_face_search_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_face_search_request) (output : get_face_search_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_face_search_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetLabelDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_label_detection_request) -> [])
      ~input_serializer:(fun (request : get_label_detection_request) ->
        Json_serializers.get_label_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.GetLabelDetection" ~service
      ~output_deserializer:Json_deserializers.get_label_detection_response_of_yojson
      ~error_deserializer

  let request context (request : get_label_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_label_detection_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_label_detection_request) (output : get_label_detection_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_label_detection_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetMediaAnalysisJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_media_analysis_job_request) -> [])
      ~input_serializer:(fun (request : get_media_analysis_job_request) ->
        Json_serializers.get_media_analysis_job_request_to_yojson request)
      ~shape_name:"RekognitionService.GetMediaAnalysisJob" ~service
      ~output_deserializer:Json_deserializers.get_media_analysis_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_media_analysis_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_media_analysis_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPersonTracking = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_person_tracking_request) -> [])
      ~input_serializer:(fun (request : get_person_tracking_request) ->
        Json_serializers.get_person_tracking_request_to_yojson request)
      ~shape_name:"RekognitionService.GetPersonTracking" ~service
      ~output_deserializer:Json_deserializers.get_person_tracking_response_of_yojson
      ~error_deserializer

  let request context (request : get_person_tracking_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_person_tracking_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_person_tracking_request) (output : get_person_tracking_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_person_tracking_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetSegmentDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_segment_detection_request) -> [])
      ~input_serializer:(fun (request : get_segment_detection_request) ->
        Json_serializers.get_segment_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.GetSegmentDetection" ~service
      ~output_deserializer:Json_deserializers.get_segment_detection_response_of_yojson
      ~error_deserializer

  let request context (request : get_segment_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_segment_detection_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_segment_detection_request) (output : get_segment_detection_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_segment_detection_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetTextDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_text_detection_request) -> [])
      ~input_serializer:(fun (request : get_text_detection_request) ->
        Json_serializers.get_text_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.GetTextDetection" ~service
      ~output_deserializer:Json_deserializers.get_text_detection_response_of_yojson
      ~error_deserializer

  let request context (request : get_text_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_text_detection_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_text_detection_request) (output : get_text_detection_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_text_detection_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module IndexFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : index_faces_request) -> [])
      ~input_serializer:(fun (request : index_faces_request) ->
        Json_serializers.index_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.IndexFaces" ~service
      ~output_deserializer:Json_deserializers.index_faces_response_of_yojson ~error_deserializer

  let request context (request : index_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : index_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCollections = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_collections_request) -> [])
      ~input_serializer:(fun (request : list_collections_request) ->
        Json_serializers.list_collections_request_to_yojson request)
      ~shape_name:"RekognitionService.ListCollections" ~service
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

  let items (output : list_collections_response) =
    match output.collection_ids with Some items -> items | None -> []
end

module ListDatasetEntries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dataset_entries_request) -> [])
      ~input_serializer:(fun (request : list_dataset_entries_request) ->
        Json_serializers.list_dataset_entries_request_to_yojson request)
      ~shape_name:"RekognitionService.ListDatasetEntries" ~service
      ~output_deserializer:Json_deserializers.list_dataset_entries_response_of_yojson
      ~error_deserializer

  let request context (request : list_dataset_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dataset_entries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dataset_entries_request) (output : list_dataset_entries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dataset_entries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dataset_entries_response) =
    match output.dataset_entries with Some items -> items | None -> []
end

module ListDatasetLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dataset_labels_request) -> [])
      ~input_serializer:(fun (request : list_dataset_labels_request) ->
        Json_serializers.list_dataset_labels_request_to_yojson request)
      ~shape_name:"RekognitionService.ListDatasetLabels" ~service
      ~output_deserializer:Json_deserializers.list_dataset_labels_response_of_yojson
      ~error_deserializer

  let request context (request : list_dataset_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dataset_labels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dataset_labels_request) (output : list_dataset_labels_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dataset_labels_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dataset_labels_response) =
    match output.dataset_label_descriptions with Some items -> items | None -> []
end

module ListFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_faces_request) -> [])
      ~input_serializer:(fun (request : list_faces_request) ->
        Json_serializers.list_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.ListFaces" ~service
      ~output_deserializer:Json_deserializers.list_faces_response_of_yojson ~error_deserializer

  let request context (request : list_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_faces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_faces_request) (output : list_faces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_faces_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_faces_response) =
    match output.faces with Some items -> items | None -> []
end

module ListMediaAnalysisJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_media_analysis_jobs_request) -> [])
      ~input_serializer:(fun (request : list_media_analysis_jobs_request) ->
        Json_serializers.list_media_analysis_jobs_request_to_yojson request)
      ~shape_name:"RekognitionService.ListMediaAnalysisJobs" ~service
      ~output_deserializer:Json_deserializers.list_media_analysis_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_media_analysis_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_media_analysis_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_media_analysis_jobs_request)
          (output : list_media_analysis_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_media_analysis_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListProjectPolicies = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_project_policies_request) -> [])
      ~input_serializer:(fun (request : list_project_policies_request) ->
        Json_serializers.list_project_policies_request_to_yojson request)
      ~shape_name:"RekognitionService.ListProjectPolicies" ~service
      ~output_deserializer:Json_deserializers.list_project_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_project_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_project_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_project_policies_request) (output : list_project_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_project_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_project_policies_response) =
    match output.project_policies with Some items -> items | None -> []
end

module ListStreamProcessors = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_stream_processors_request) -> [])
      ~input_serializer:(fun (request : list_stream_processors_request) ->
        Json_serializers.list_stream_processors_request_to_yojson request)
      ~shape_name:"RekognitionService.ListStreamProcessors" ~service
      ~output_deserializer:Json_deserializers.list_stream_processors_response_of_yojson
      ~error_deserializer

  let request context (request : list_stream_processors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stream_processors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stream_processors_request) (output : list_stream_processors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stream_processors_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"RekognitionService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListUsers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidPaginationTokenException _ ->
        "com.amazonaws.rekognition#InvalidPaginationTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidPaginationTokenException" ->
          `InvalidPaginationTokenException
            (Json_deserializers.invalid_pagination_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_users_request) -> [])
      ~input_serializer:(fun (request : list_users_request) ->
        Json_serializers.list_users_request_to_yojson request)
      ~shape_name:"RekognitionService.ListUsers" ~service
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
    match output.users with Some items -> items | None -> []
end

module PutProjectPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidPolicyRevisionIdException _ ->
        "com.amazonaws.rekognition#InvalidPolicyRevisionIdException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `MalformedPolicyDocumentException _ ->
        "com.amazonaws.rekognition#MalformedPolicyDocumentException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.rekognition#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidPolicyRevisionIdException" ->
          `InvalidPolicyRevisionIdException
            (Json_deserializers.invalid_policy_revision_id_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_project_policy_request) -> [])
      ~input_serializer:(fun (request : put_project_policy_request) ->
        Json_serializers.put_project_policy_request_to_yojson request)
      ~shape_name:"RekognitionService.PutProjectPolicy" ~service
      ~output_deserializer:Json_deserializers.put_project_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_project_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_project_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RecognizeCelebrities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : recognize_celebrities_request) -> [])
      ~input_serializer:(fun (request : recognize_celebrities_request) ->
        Json_serializers.recognize_celebrities_request_to_yojson request)
      ~shape_name:"RekognitionService.RecognizeCelebrities" ~service
      ~output_deserializer:Json_deserializers.recognize_celebrities_response_of_yojson
      ~error_deserializer

  let request context (request : recognize_celebrities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : recognize_celebrities_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchFaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_faces_request) -> [])
      ~input_serializer:(fun (request : search_faces_request) ->
        Json_serializers.search_faces_request_to_yojson request)
      ~shape_name:"RekognitionService.SearchFaces" ~service
      ~output_deserializer:Json_deserializers.search_faces_response_of_yojson ~error_deserializer

  let request context (request : search_faces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_faces_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchFacesByImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_faces_by_image_request) -> [])
      ~input_serializer:(fun (request : search_faces_by_image_request) ->
        Json_serializers.search_faces_by_image_request_to_yojson request)
      ~shape_name:"RekognitionService.SearchFacesByImage" ~service
      ~output_deserializer:Json_deserializers.search_faces_by_image_response_of_yojson
      ~error_deserializer

  let request context (request : search_faces_by_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_faces_by_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchUsers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_users_request) -> [])
      ~input_serializer:(fun (request : search_users_request) ->
        Json_serializers.search_users_request_to_yojson request)
      ~shape_name:"RekognitionService.SearchUsers" ~service
      ~output_deserializer:Json_deserializers.search_users_response_of_yojson ~error_deserializer

  let request context (request : search_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_users_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchUsersByImage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `ImageTooLargeException _ -> "com.amazonaws.rekognition#ImageTooLargeException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidImageFormatException _ -> "com.amazonaws.rekognition#InvalidImageFormatException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ImageTooLargeException" ->
          `ImageTooLargeException (Json_deserializers.image_too_large_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidImageFormatException" ->
          `InvalidImageFormatException
            (Json_deserializers.invalid_image_format_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_users_by_image_request) -> [])
      ~input_serializer:(fun (request : search_users_by_image_request) ->
        Json_serializers.search_users_by_image_request_to_yojson request)
      ~shape_name:"RekognitionService.SearchUsersByImage" ~service
      ~output_deserializer:Json_deserializers.search_users_by_image_response_of_yojson
      ~error_deserializer

  let request context (request : search_users_by_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_users_by_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartCelebrityRecognition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_celebrity_recognition_request) -> [])
      ~input_serializer:(fun (request : start_celebrity_recognition_request) ->
        Json_serializers.start_celebrity_recognition_request_to_yojson request)
      ~shape_name:"RekognitionService.StartCelebrityRecognition" ~service
      ~output_deserializer:Json_deserializers.start_celebrity_recognition_response_of_yojson
      ~error_deserializer

  let request context (request : start_celebrity_recognition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_celebrity_recognition_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartContentModeration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_content_moderation_request) -> [])
      ~input_serializer:(fun (request : start_content_moderation_request) ->
        Json_serializers.start_content_moderation_request_to_yojson request)
      ~shape_name:"RekognitionService.StartContentModeration" ~service
      ~output_deserializer:Json_deserializers.start_content_moderation_response_of_yojson
      ~error_deserializer

  let request context (request : start_content_moderation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_content_moderation_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFaceDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_face_detection_request) -> [])
      ~input_serializer:(fun (request : start_face_detection_request) ->
        Json_serializers.start_face_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.StartFaceDetection" ~service
      ~output_deserializer:Json_deserializers.start_face_detection_response_of_yojson
      ~error_deserializer

  let request context (request : start_face_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_face_detection_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFaceSearch = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_face_search_request) -> [])
      ~input_serializer:(fun (request : start_face_search_request) ->
        Json_serializers.start_face_search_request_to_yojson request)
      ~shape_name:"RekognitionService.StartFaceSearch" ~service
      ~output_deserializer:Json_deserializers.start_face_search_response_of_yojson
      ~error_deserializer

  let request context (request : start_face_search_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_face_search_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartLabelDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_label_detection_request) -> [])
      ~input_serializer:(fun (request : start_label_detection_request) ->
        Json_serializers.start_label_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.StartLabelDetection" ~service
      ~output_deserializer:Json_deserializers.start_label_detection_response_of_yojson
      ~error_deserializer

  let request context (request : start_label_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_label_detection_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMediaAnalysisJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidManifestException _ -> "com.amazonaws.rekognition#InvalidManifestException"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ResourceNotReadyException _ -> "com.amazonaws.rekognition#ResourceNotReadyException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidManifestException" ->
          `InvalidManifestException
            (Json_deserializers.invalid_manifest_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_media_analysis_job_request) -> [])
      ~input_serializer:(fun (request : start_media_analysis_job_request) ->
        Json_serializers.start_media_analysis_job_request_to_yojson request)
      ~shape_name:"RekognitionService.StartMediaAnalysisJob" ~service
      ~output_deserializer:Json_deserializers.start_media_analysis_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_media_analysis_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_media_analysis_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartPersonTracking = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_person_tracking_request) -> [])
      ~input_serializer:(fun (request : start_person_tracking_request) ->
        Json_serializers.start_person_tracking_request_to_yojson request)
      ~shape_name:"RekognitionService.StartPersonTracking" ~service
      ~output_deserializer:Json_deserializers.start_person_tracking_response_of_yojson
      ~error_deserializer

  let request context (request : start_person_tracking_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_person_tracking_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartProjectVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_project_version_request) -> [])
      ~input_serializer:(fun (request : start_project_version_request) ->
        Json_serializers.start_project_version_request_to_yojson request)
      ~shape_name:"RekognitionService.StartProjectVersion" ~service
      ~output_deserializer:Json_deserializers.start_project_version_response_of_yojson
      ~error_deserializer

  let request context (request : start_project_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_project_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSegmentDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_segment_detection_request) -> [])
      ~input_serializer:(fun (request : start_segment_detection_request) ->
        Json_serializers.start_segment_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.StartSegmentDetection" ~service
      ~output_deserializer:Json_deserializers.start_segment_detection_response_of_yojson
      ~error_deserializer

  let request context (request : start_segment_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_segment_detection_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_stream_processor_request) -> [])
      ~input_serializer:(fun (request : start_stream_processor_request) ->
        Json_serializers.start_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.StartStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.start_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : start_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTextDetection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.rekognition#IdempotentParameterMismatchException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `InvalidS3ObjectException _ -> "com.amazonaws.rekognition#InvalidS3ObjectException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | `VideoTooLargeException _ -> "com.amazonaws.rekognition#VideoTooLargeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidS3ObjectException" ->
          `InvalidS3ObjectException
            (Json_deserializers.invalid_s3_object_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "VideoTooLargeException" ->
          `VideoTooLargeException (Json_deserializers.video_too_large_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_text_detection_request) -> [])
      ~input_serializer:(fun (request : start_text_detection_request) ->
        Json_serializers.start_text_detection_request_to_yojson request)
      ~shape_name:"RekognitionService.StartTextDetection" ~service
      ~output_deserializer:Json_deserializers.start_text_detection_response_of_yojson
      ~error_deserializer

  let request context (request : start_text_detection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_text_detection_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopProjectVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_project_version_request) -> [])
      ~input_serializer:(fun (request : stop_project_version_request) ->
        Json_serializers.stop_project_version_request_to_yojson request)
      ~shape_name:"RekognitionService.StopProjectVersion" ~service
      ~output_deserializer:Json_deserializers.stop_project_version_response_of_yojson
      ~error_deserializer

  let request context (request : stop_project_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_project_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_stream_processor_request) -> [])
      ~input_serializer:(fun (request : stop_stream_processor_request) ->
        Json_serializers.stop_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.StopStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.stop_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : stop_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.rekognition#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"RekognitionService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"RekognitionService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDatasetEntries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.rekognition#LimitExceededException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_dataset_entries_request) -> [])
      ~input_serializer:(fun (request : update_dataset_entries_request) ->
        Json_serializers.update_dataset_entries_request_to_yojson request)
      ~shape_name:"RekognitionService.UpdateDatasetEntries" ~service
      ~output_deserializer:Json_deserializers.update_dataset_entries_response_of_yojson
      ~error_deserializer

  let request context (request : update_dataset_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dataset_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStreamProcessor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.rekognition#AccessDeniedException"
    | `InternalServerError _ -> "com.amazonaws.rekognition#InternalServerError"
    | `InvalidParameterException _ -> "com.amazonaws.rekognition#InvalidParameterException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.rekognition#ProvisionedThroughputExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.rekognition#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.rekognition#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.rekognition#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerError" ->
          `InternalServerError (Json_deserializers.internal_server_error_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_stream_processor_request) -> [])
      ~input_serializer:(fun (request : update_stream_processor_request) ->
        Json_serializers.update_stream_processor_request_to_yojson request)
      ~shape_name:"RekognitionService.UpdateStreamProcessor" ~service
      ~output_deserializer:Json_deserializers.update_stream_processor_response_of_yojson
      ~error_deserializer

  let request context (request : update_stream_processor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stream_processor_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_project_versions_response (x : describe_project_versions_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "ProjectVersionDescriptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_project_version_descriptions v)
            x.project_version_descriptions );
      ]

  and jmespath_of_project_version_descriptions (x : project_version_descriptions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_project_version_description v) x)

  and jmespath_of_project_version_description (x : project_version_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "FeatureConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_customization_feature_config v)
            x.feature_config );
        ( "BaseModelVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.base_model_version );
        ( "Feature",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_customization_feature v)
            x.feature );
        ( "VersionDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.version_description );
        ( "SourceProjectVersionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_project_version_arn );
        ( "MaxInferenceUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_inference_units );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "ManifestSummary",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ground_truth_manifest v)
            x.manifest_summary );
        ( "EvaluationResult",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_result v)
            x.evaluation_result );
        ( "TestingDataResult",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_testing_data_result v)
            x.testing_data_result );
        ( "TrainingDataResult",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_training_data_result v)
            x.training_data_result );
        ( "OutputConfig",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_output_config v) x.output_config
        );
        ( "TrainingEndTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.training_end_timestamp );
        ( "BillableTrainingTimeInSeconds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.billable_training_time_in_seconds );
        ( "StatusMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_message
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_project_version_status v)
            x.status );
        ( "MinInferenceUnits",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.min_inference_units );
        ( "CreationTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_timestamp );
        ( "ProjectVersionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.project_version_arn );
      ]

  and jmespath_of_customization_feature_config (x : customization_feature_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ContentModeration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_customization_feature_content_moderation_config v)
            x.content_moderation );
      ]

  and jmespath_of_customization_feature_content_moderation_config
      (x : customization_feature_content_moderation_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ConfidenceThreshold",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.confidence_threshold );
      ]

  and jmespath_of_customization_feature (x : customization_feature) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CUSTOM_LABELS -> "CUSTOM_LABELS"
      | CONTENT_MODERATION -> "CONTENT_MODERATION"
      | Unknown_value v -> v)

  and jmespath_of_ground_truth_manifest (x : ground_truth_manifest) =
    Smaws_Lib.Jmespath.Object
      [
        ( "S3Object",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_s3_object v) x.s3_object );
      ]

  and jmespath_of_s3_object (x : s3_object) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "Bucket",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket );
      ]

  and jmespath_of_evaluation_result (x : evaluation_result) =
    Smaws_Lib.Jmespath.Object
      [
        ("Summary", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_summary v) x.summary);
        ( "F1Score",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.f1_score );
      ]

  and jmespath_of_summary (x : summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "S3Object",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_s3_object v) x.s3_object );
      ]

  and jmespath_of_testing_data_result (x : testing_data_result) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Validation",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_validation_data v) x.validation
        );
        ("Output", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_testing_data v) x.output);
        ("Input", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_testing_data v) x.input);
      ]

  and jmespath_of_validation_data (x : validation_data) =
    Smaws_Lib.Jmespath.Object
      [ ("Assets", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_assets v) x.assets) ]

  and jmespath_of_assets (x : assets) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_asset v) x)

  and jmespath_of_asset (x : asset) =
    Smaws_Lib.Jmespath.Object
      [
        ( "GroundTruthManifest",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ground_truth_manifest v)
            x.ground_truth_manifest );
      ]

  and jmespath_of_testing_data (x : testing_data) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AutoCreate",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.auto_create );
        ("Assets", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_assets v) x.assets);
      ]

  and jmespath_of_training_data_result (x : training_data_result) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Validation",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_validation_data v) x.validation
        );
        ( "Output",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_training_data v) x.output );
        ("Input", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_training_data v) x.input);
      ]

  and jmespath_of_training_data (x : training_data) =
    Smaws_Lib.Jmespath.Object
      [ ("Assets", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_assets v) x.assets) ]

  and jmespath_of_output_config (x : output_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "S3KeyPrefix",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_key_prefix
        );
        ( "S3Bucket",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.s3_bucket );
      ]

  and jmespath_of_project_version_status (x : project_version_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EXPIRED -> "EXPIRED"
      | DEPRECATED -> "DEPRECATED"
      | COPYING_FAILED -> "COPYING_FAILED"
      | COPYING_COMPLETED -> "COPYING_COMPLETED"
      | COPYING_IN_PROGRESS -> "COPYING_IN_PROGRESS"
      | DELETING -> "DELETING"
      | STOPPED -> "STOPPED"
      | STOPPING -> "STOPPING"
      | FAILED -> "FAILED"
      | RUNNING -> "RUNNING"
      | STARTING -> "STARTING"
      | TRAINING_FAILED -> "TRAINING_FAILED"
      | TRAINING_COMPLETED -> "TRAINING_COMPLETED"
      | TRAINING_IN_PROGRESS -> "TRAINING_IN_PROGRESS"
      | Unknown_value v -> v)

  let project_version_running =
    {
      Smaws_Lib.Waiter.name = "ProjectVersionRunning";
      operation = DescribeProjectVersions.operation;
      to_jmespath = jmespath_of_describe_project_versions_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProjectVersionDescriptions[].Status";
                  expected = "RUNNING";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProjectVersionDescriptions[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_project_version_running context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait project_version_running input

  let project_version_training_completed =
    {
      Smaws_Lib.Waiter.name = "ProjectVersionTrainingCompleted";
      operation = DescribeProjectVersions.operation;
      to_jmespath = jmespath_of_describe_project_versions_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProjectVersionDescriptions[].Status";
                  expected = "TRAINING_COMPLETED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ProjectVersionDescriptions[].Status";
                  expected = "TRAINING_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_project_version_training_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait project_version_training_completed input
end
