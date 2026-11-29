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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fhir_datastores_request) (output : list_fhir_datastores_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fhir_datastores_request) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fhir_export_jobs_request) (output : list_fhir_export_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fhir_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fhir_import_jobs_request) (output : list_fhir_import_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fhir_import_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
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

module Waiters = struct
  let rec jmespath_of_describe_fhir_datastore_response (x : describe_fhir_datastore_response) =
    Smaws_Lib.Jmespath.Object
      [ ("DatastoreProperties", jmespath_of_datastore_properties x.datastore_properties) ]

  and jmespath_of_datastore_properties (x : datastore_properties) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ProfileConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_profile_configuration v)
            x.profile_configuration );
        ( "AnalyticsConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_analytics_configuration v)
            x.analytics_configuration );
        ( "NlpConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_nlp_configuration v)
            x.nlp_configuration );
        ( "ErrorCause",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_error_cause v) x.error_cause );
        ( "IdentityProviderConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_identity_provider_configuration v)
            x.identity_provider_configuration );
        ( "PreloadDataConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_preload_data_config v)
            x.preload_data_config );
        ( "SseConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_sse_configuration v)
            x.sse_configuration );
        ("DatastoreEndpoint", Smaws_Lib.Jmespath.String x.datastore_endpoint);
        ("DatastoreTypeVersion", jmespath_of_fhir_version x.datastore_type_version);
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ("DatastoreStatus", jmespath_of_datastore_status x.datastore_status);
        ( "DatastoreName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.datastore_name
        );
        ("DatastoreArn", Smaws_Lib.Jmespath.String x.datastore_arn);
        ("DatastoreId", Smaws_Lib.Jmespath.String x.datastore_id);
      ]

  and jmespath_of_profile_configuration (x : profile_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DefaultProfiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_default_profiles v)
            x.default_profiles );
      ]

  and jmespath_of_default_profiles (x : default_profiles) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_analytics_configuration (x : analytics_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_analytics_status v) x.status );
      ]

  and jmespath_of_analytics_status (x : analytics_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PAUSED -> "PAUSED"
      | PAUSING -> "PAUSING"
      | DISABLING -> "DISABLING"
      | DISABLED -> "DISABLED"
      | ENABLING -> "ENABLING"
      | ENABLED -> "ENABLED"
      | Unknown_value v -> v)

  and jmespath_of_nlp_configuration (x : nlp_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("Status", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_nlp_status v) x.status);
      ]

  and jmespath_of_nlp_status (x : nlp_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLING -> "DISABLING"
      | ENABLING -> "ENABLING"
      | DISABLED -> "DISABLED"
      | ENABLED -> "ENABLED"
      | Unknown_value v -> v)

  and jmespath_of_error_cause (x : error_cause) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ErrorCategory",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_error_category v)
            x.error_category );
        ( "ErrorMessage",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.error_message
        );
      ]

  and jmespath_of_error_category (x : error_category) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NON_RETRYABLE_ERROR -> "NON_RETRYABLE_ERROR"
      | RETRYABLE_ERROR -> "RETRYABLE_ERROR"
      | Unknown_value v -> v)

  and jmespath_of_identity_provider_configuration (x : identity_provider_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IdpLambdaArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.idp_lambda_arn
        );
        ( "Metadata",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.metadata );
        ( "FineGrainedAuthorizationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.fine_grained_authorization_enabled );
        ("AuthorizationStrategy", jmespath_of_authorization_strategy x.authorization_strategy);
      ]

  and jmespath_of_authorization_strategy (x : authorization_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AWS_AUTH -> "AWS_AUTH"
      | SMART_ON_FHIR -> "SMART_ON_FHIR"
      | SMARTV1 -> "SMART_ON_FHIR_V1"
      | Unknown_value v -> v)

  and jmespath_of_preload_data_config (x : preload_data_config) =
    Smaws_Lib.Jmespath.Object
      [ ("PreloadDataType", jmespath_of_preload_data_type x.preload_data_type) ]

  and jmespath_of_preload_data_type (x : preload_data_type) =
    Smaws_Lib.Jmespath.String (match x with SYNTHEA -> "SYNTHEA" | Unknown_value v -> v)

  and jmespath_of_sse_configuration (x : sse_configuration) =
    Smaws_Lib.Jmespath.Object
      [ ("KmsEncryptionConfig", jmespath_of_kms_encryption_config x.kms_encryption_config) ]

  and jmespath_of_kms_encryption_config (x : kms_encryption_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ("CmkType", jmespath_of_cmk_type x.cmk_type);
      ]

  and jmespath_of_cmk_type (x : cmk_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AO_CMK -> "AWS_OWNED_KMS_KEY"
      | CM_CMK -> "CUSTOMER_MANAGED_KMS_KEY"
      | Unknown_value v -> v)

  and jmespath_of_fhir_version (x : fhir_version) =
    Smaws_Lib.Jmespath.String (match x with R4 -> "R4" | Unknown_value v -> v)

  and jmespath_of_datastore_status (x : datastore_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATE_FAILED -> "UPDATE_FAILED"
      | UPDATING -> "UPDATING"
      | CREATE_FAILED -> "CREATE_FAILED"
      | DELETED -> "DELETED"
      | DELETING -> "DELETING"
      | ACTIVE -> "ACTIVE"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  and jmespath_of_describe_fhir_export_job_response (x : describe_fhir_export_job_response) =
    Smaws_Lib.Jmespath.Object
      [ ("ExportJobProperties", jmespath_of_export_job_properties x.export_job_properties) ]

  and jmespath_of_export_job_properties (x : export_job_properties) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "DataAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_access_role_arn );
        ("OutputDataConfig", jmespath_of_output_data_config x.output_data_config);
        ("DatastoreId", Smaws_Lib.Jmespath.String x.datastore_id);
        ( "EndTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ("SubmitTime", Smaws_Lib.Waiter.Convert.of_timestamp x.submit_time);
        ("JobStatus", jmespath_of_job_status x.job_status);
        ( "JobName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.job_name );
        ("JobId", Smaws_Lib.Jmespath.String x.job_id);
      ]

  and jmespath_of_output_data_config (x : output_data_config) =
    match x with
    | S3Configuration v ->
        Smaws_Lib.Jmespath.Object [ ("S3Configuration", jmespath_of_s3_configuration v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_s3_configuration (x : s3_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("KmsKeyId", Smaws_Lib.Jmespath.String x.kms_key_id);
        ("S3Uri", Smaws_Lib.Jmespath.String x.s3_uri);
      ]

  and jmespath_of_job_status (x : job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CANCEL_FAILED -> "CANCEL_FAILED"
      | CANCEL_COMPLETED -> "CANCEL_COMPLETED"
      | CANCEL_IN_PROGRESS -> "CANCEL_IN_PROGRESS"
      | CANCEL_SUBMITTED -> "CANCEL_SUBMITTED"
      | FAILED -> "FAILED"
      | COMPLETED -> "COMPLETED"
      | COMPLETED_WITH_ERRORS -> "COMPLETED_WITH_ERRORS"
      | IN_PROGRESS -> "IN_PROGRESS"
      | QUEUED -> "QUEUED"
      | SUBMITTED -> "SUBMITTED"
      | Unknown_value v -> v)

  and jmespath_of_describe_fhir_import_job_response (x : describe_fhir_import_job_response) =
    Smaws_Lib.Jmespath.Object
      [ ("ImportJobProperties", jmespath_of_import_job_properties x.import_job_properties) ]

  and jmespath_of_import_job_properties (x : import_job_properties) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ValidationLevel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_validation_level v)
            x.validation_level );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "DataAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_access_role_arn );
        ( "JobProgressReport",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_job_progress_report v)
            x.job_progress_report );
        ( "JobOutputDataConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_output_data_config v)
            x.job_output_data_config );
        ("InputDataConfig", jmespath_of_input_data_config x.input_data_config);
        ("DatastoreId", Smaws_Lib.Jmespath.String x.datastore_id);
        ( "EndTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.end_time );
        ("SubmitTime", Smaws_Lib.Waiter.Convert.of_timestamp x.submit_time);
        ("JobStatus", jmespath_of_job_status x.job_status);
        ( "JobName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.job_name );
        ("JobId", Smaws_Lib.Jmespath.String x.job_id);
      ]

  and jmespath_of_validation_level (x : validation_level) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MINIMAL -> "minimal"
      | STRUCTURE_ONLY -> "structure-only"
      | STRICT -> "strict"
      | Unknown_value v -> v)

  and jmespath_of_job_progress_report (x : job_progress_report) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Throughput",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.throughput );
        ( "TotalNumberOfFilesReadWithCustomerError",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_files_read_with_customer_error );
        ( "TotalNumberOfResourcesWithCustomerError",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_resources_with_customer_error );
        ( "TotalNumberOfResourcesImported",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_resources_imported );
        ( "TotalNumberOfResourcesScanned",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_resources_scanned );
        ( "TotalNumberOfImportedFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_imported_files );
        ( "TotalSizeOfScannedFilesInMB",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.total_size_of_scanned_files_in_m_b );
        ( "TotalNumberOfScannedFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_number_of_scanned_files );
      ]

  and jmespath_of_input_data_config (x : input_data_config) =
    match x with
    | S3Uri v -> Smaws_Lib.Jmespath.Object [ ("S3Uri", Smaws_Lib.Jmespath.String v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  let fhir_datastore_active =
    {
      Smaws_Lib.Waiter.name = "FHIRDatastoreActive";
      operation = DescribeFHIRDatastore.operation;
      to_jmespath = jmespath_of_describe_fhir_datastore_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DatastoreProperties.DatastoreStatus";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DatastoreProperties.DatastoreStatus";
                  expected = "CREATE_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DatastoreProperties.DatastoreStatus";
                  expected = "DELETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 60.;
      max_delay = 120.;
    }

  let wait_until_fhir_datastore_active context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait fhir_datastore_active input

  let fhir_datastore_deleted =
    {
      Smaws_Lib.Waiter.name = "FHIRDatastoreDeleted";
      operation = DescribeFHIRDatastore.operation;
      to_jmespath = jmespath_of_describe_fhir_datastore_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DatastoreProperties.DatastoreStatus";
                  expected = "DELETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_fhir_datastore_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait fhir_datastore_deleted input

  let fhir_export_job_completed =
    {
      Smaws_Lib.Waiter.name = "FHIRExportJobCompleted";
      operation = DescribeFHIRExportJob.operation;
      to_jmespath = jmespath_of_describe_fhir_export_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportJobProperties.JobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportJobProperties.JobStatus";
                  expected = "COMPLETED_WITH_ERRORS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportJobProperties.JobStatus";
                  expected = "CANCEL_COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportJobProperties.JobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ExportJobProperties.JobStatus";
                  expected = "CANCEL_FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_fhir_export_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait fhir_export_job_completed input

  let fhir_import_job_completed =
    {
      Smaws_Lib.Waiter.name = "FHIRImportJobCompleted";
      operation = DescribeFHIRImportJob.operation;
      to_jmespath = jmespath_of_describe_fhir_import_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportJobProperties.JobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportJobProperties.JobStatus";
                  expected = "COMPLETED_WITH_ERRORS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ImportJobProperties.JobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_fhir_import_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait fhir_import_job_completed input
end
