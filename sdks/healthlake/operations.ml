open Types
open Service_metadata

module CreateFHIRDatastore = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_fhir_datastore_request) -> [])
      ~input_serializer:(fun (request : create_fhir_datastore_request) ->
        Json_serializers.create_fhir_datastore_request_to_yojson request)
      ~shape_name:"HealthLake.CreateFHIRDatastore" ~service
      ~output_deserializer:Json_deserializers.create_fhir_datastore_response_of_yojson
      ~error_deserializer

  let request context (request : create_fhir_datastore_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fhir_datastore_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFHIRDatastore = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.healthlake#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_fhir_datastore_request) -> [])
      ~input_serializer:(fun (request : delete_fhir_datastore_request) ->
        Json_serializers.delete_fhir_datastore_request_to_yojson request)
      ~shape_name:"HealthLake.DeleteFHIRDatastore" ~service
      ~output_deserializer:Json_deserializers.delete_fhir_datastore_response_of_yojson
      ~error_deserializer

  let request context (request : delete_fhir_datastore_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fhir_datastore_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFHIRDatastore = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fhir_datastore_request) -> [])
      ~input_serializer:(fun (request : describe_fhir_datastore_request) ->
        Json_serializers.describe_fhir_datastore_request_to_yojson request)
      ~shape_name:"HealthLake.DescribeFHIRDatastore" ~service
      ~output_deserializer:Json_deserializers.describe_fhir_datastore_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fhir_datastore_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fhir_datastore_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFHIRExportJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fhir_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_fhir_export_job_request) ->
        Json_serializers.describe_fhir_export_job_request_to_yojson request)
      ~shape_name:"HealthLake.DescribeFHIRExportJob" ~service
      ~output_deserializer:Json_deserializers.describe_fhir_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fhir_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fhir_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFHIRImportJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_fhir_import_job_request) -> [])
      ~input_serializer:(fun (request : describe_fhir_import_job_request) ->
        Json_serializers.describe_fhir_import_job_request_to_yojson request)
      ~shape_name:"HealthLake.DescribeFHIRImportJob" ~service
      ~output_deserializer:Json_deserializers.describe_fhir_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fhir_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fhir_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFHIRDatastores = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fhir_datastores_request) -> [])
      ~input_serializer:(fun (request : list_fhir_datastores_request) ->
        Json_serializers.list_fhir_datastores_request_to_yojson request)
      ~shape_name:"HealthLake.ListFHIRDatastores" ~service
      ~output_deserializer:Json_deserializers.list_fhir_datastores_response_of_yojson
      ~error_deserializer

  let request context (request : list_fhir_datastores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fhir_datastores_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFHIRExportJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fhir_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_fhir_export_jobs_request) ->
        Json_serializers.list_fhir_export_jobs_request_to_yojson request)
      ~shape_name:"HealthLake.ListFHIRExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_fhir_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_fhir_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fhir_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFHIRImportJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_fhir_import_jobs_request) -> [])
      ~input_serializer:(fun (request : list_fhir_import_jobs_request) ->
        Json_serializers.list_fhir_import_jobs_request_to_yojson request)
      ~shape_name:"HealthLake.ListFHIRImportJobs" ~service
      ~output_deserializer:Json_deserializers.list_fhir_import_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_fhir_import_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fhir_import_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"HealthLake.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFHIRExportJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_fhir_export_job_request) -> [])
      ~input_serializer:(fun (request : start_fhir_export_job_request) ->
        Json_serializers.start_fhir_export_job_request_to_yojson request)
      ~shape_name:"HealthLake.StartFHIRExportJob" ~service
      ~output_deserializer:Json_deserializers.start_fhir_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_fhir_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_fhir_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFHIRImportJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_fhir_import_job_request) -> [])
      ~input_serializer:(fun (request : start_fhir_import_job_request) ->
        Json_serializers.start_fhir_import_job_request_to_yojson request)
      ~shape_name:"HealthLake.StartFHIRImportJob" ~service
      ~output_deserializer:Json_deserializers.start_fhir_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_fhir_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_fhir_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"HealthLake.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"HealthLake.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFHIRDatastore = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.healthlake#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.healthlake#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.healthlake#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.healthlake#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.healthlake#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.healthlake#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_fhir_datastore_request) -> [])
      ~input_serializer:(fun (request : update_fhir_datastore_request) ->
        Json_serializers.update_fhir_datastore_request_to_yojson request)
      ~shape_name:"HealthLake.UpdateFHIRDatastore" ~service
      ~output_deserializer:Json_deserializers.update_fhir_datastore_response_of_yojson
      ~error_deserializer

  let request context (request : update_fhir_datastore_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_fhir_datastore_request) =
    Smaws_Lib.Direct.call context operation request
end
