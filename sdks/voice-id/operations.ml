open Types
open Service_metadata

module CreateDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_domain_request) -> [])
      ~input_serializer:(fun (request : create_domain_request) ->
        Json_serializers.create_domain_request_to_yojson request)
      ~shape_name:"VoiceID.CreateDomain" ~service
      ~output_deserializer:Json_deserializers.create_domain_response_of_yojson ~error_deserializer

  let request context (request : create_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_domain_request) -> [])
      ~input_serializer:(fun (request : delete_domain_request) ->
        Json_serializers.delete_domain_request_to_yojson request)
      ~shape_name:"VoiceID.DeleteDomain" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_domain_request) -> [])
      ~input_serializer:(fun (request : describe_domain_request) ->
        Json_serializers.describe_domain_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeDomain" ~service
      ~output_deserializer:Json_deserializers.describe_domain_response_of_yojson ~error_deserializer

  let request context (request : describe_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDomains = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_domains_request) -> [])
      ~input_serializer:(fun (request : list_domains_request) ->
        Json_serializers.list_domains_request_to_yojson request)
      ~shape_name:"VoiceID.ListDomains" ~service
      ~output_deserializer:Json_deserializers.list_domains_response_of_yojson ~error_deserializer

  let request context (request : list_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_domains_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_domains_request) (output : list_domains_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_domains_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_domains_response) =
    match output.domain_summaries with Some items -> items | None -> []
end

module UpdateDomain = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : update_domain_request) -> [])
      ~input_serializer:(fun (request : update_domain_request) ->
        Json_serializers.update_domain_request_to_yojson request)
      ~shape_name:"VoiceID.UpdateDomain" ~service
      ~output_deserializer:Json_deserializers.update_domain_response_of_yojson ~error_deserializer

  let request context (request : update_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateFraudster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : associate_fraudster_request) -> [])
      ~input_serializer:(fun (request : associate_fraudster_request) ->
        Json_serializers.associate_fraudster_request_to_yojson request)
      ~shape_name:"VoiceID.AssociateFraudster" ~service
      ~output_deserializer:Json_deserializers.associate_fraudster_response_of_yojson
      ~error_deserializer

  let request context (request : associate_fraudster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_fraudster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWatchlist = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_watchlist_request) -> [])
      ~input_serializer:(fun (request : create_watchlist_request) ->
        Json_serializers.create_watchlist_request_to_yojson request)
      ~shape_name:"VoiceID.CreateWatchlist" ~service
      ~output_deserializer:Json_deserializers.create_watchlist_response_of_yojson
      ~error_deserializer

  let request context (request : create_watchlist_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_watchlist_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFraudster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_fraudster_request) -> [])
      ~input_serializer:(fun (request : delete_fraudster_request) ->
        Json_serializers.delete_fraudster_request_to_yojson request)
      ~shape_name:"VoiceID.DeleteFraudster" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_fraudster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fraudster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSpeaker = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_speaker_request) -> [])
      ~input_serializer:(fun (request : delete_speaker_request) ->
        Json_serializers.delete_speaker_request_to_yojson request)
      ~shape_name:"VoiceID.DeleteSpeaker" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_speaker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_speaker_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWatchlist = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_watchlist_request) -> [])
      ~input_serializer:(fun (request : delete_watchlist_request) ->
        Json_serializers.delete_watchlist_request_to_yojson request)
      ~shape_name:"VoiceID.DeleteWatchlist" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_watchlist_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_watchlist_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFraudster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_fraudster_request) -> [])
      ~input_serializer:(fun (request : describe_fraudster_request) ->
        Json_serializers.describe_fraudster_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeFraudster" ~service
      ~output_deserializer:Json_deserializers.describe_fraudster_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fraudster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fraudster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFraudsterRegistrationJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_fraudster_registration_job_request) -> [])
      ~input_serializer:(fun (request : describe_fraudster_registration_job_request) ->
        Json_serializers.describe_fraudster_registration_job_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeFraudsterRegistrationJob" ~service
      ~output_deserializer:Json_deserializers.describe_fraudster_registration_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_fraudster_registration_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fraudster_registration_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpeaker = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_speaker_request) -> [])
      ~input_serializer:(fun (request : describe_speaker_request) ->
        Json_serializers.describe_speaker_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeSpeaker" ~service
      ~output_deserializer:Json_deserializers.describe_speaker_response_of_yojson
      ~error_deserializer

  let request context (request : describe_speaker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_speaker_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpeakerEnrollmentJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_speaker_enrollment_job_request) -> [])
      ~input_serializer:(fun (request : describe_speaker_enrollment_job_request) ->
        Json_serializers.describe_speaker_enrollment_job_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeSpeakerEnrollmentJob" ~service
      ~output_deserializer:Json_deserializers.describe_speaker_enrollment_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_speaker_enrollment_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_speaker_enrollment_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWatchlist = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_watchlist_request) -> [])
      ~input_serializer:(fun (request : describe_watchlist_request) ->
        Json_serializers.describe_watchlist_request_to_yojson request)
      ~shape_name:"VoiceID.DescribeWatchlist" ~service
      ~output_deserializer:Json_deserializers.describe_watchlist_response_of_yojson
      ~error_deserializer

  let request context (request : describe_watchlist_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_watchlist_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateFraudster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : disassociate_fraudster_request) -> [])
      ~input_serializer:(fun (request : disassociate_fraudster_request) ->
        Json_serializers.disassociate_fraudster_request_to_yojson request)
      ~shape_name:"VoiceID.DisassociateFraudster" ~service
      ~output_deserializer:Json_deserializers.disassociate_fraudster_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_fraudster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_fraudster_request) =
    Smaws_Lib.Direct.call context operation request
end

module EvaluateSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : evaluate_session_request) -> [])
      ~input_serializer:(fun (request : evaluate_session_request) ->
        Json_serializers.evaluate_session_request_to_yojson request)
      ~shape_name:"VoiceID.EvaluateSession" ~service
      ~output_deserializer:Json_deserializers.evaluate_session_response_of_yojson
      ~error_deserializer

  let request context (request : evaluate_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : evaluate_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFraudsterRegistrationJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_fraudster_registration_jobs_request) -> [])
      ~input_serializer:(fun (request : list_fraudster_registration_jobs_request) ->
        Json_serializers.list_fraudster_registration_jobs_request_to_yojson request)
      ~shape_name:"VoiceID.ListFraudsterRegistrationJobs" ~service
      ~output_deserializer:Json_deserializers.list_fraudster_registration_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_fraudster_registration_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fraudster_registration_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fraudster_registration_jobs_request)
          (output : list_fraudster_registration_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fraudster_registration_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fraudster_registration_jobs_response) =
    match output.job_summaries with Some items -> items | None -> []
end

module ListFraudsters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_fraudsters_request) -> [])
      ~input_serializer:(fun (request : list_fraudsters_request) ->
        Json_serializers.list_fraudsters_request_to_yojson request)
      ~shape_name:"VoiceID.ListFraudsters" ~service
      ~output_deserializer:Json_deserializers.list_fraudsters_response_of_yojson ~error_deserializer

  let request context (request : list_fraudsters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_fraudsters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_fraudsters_request) (output : list_fraudsters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_fraudsters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_fraudsters_response) =
    match output.fraudster_summaries with Some items -> items | None -> []
end

module ListSpeakerEnrollmentJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_speaker_enrollment_jobs_request) -> [])
      ~input_serializer:(fun (request : list_speaker_enrollment_jobs_request) ->
        Json_serializers.list_speaker_enrollment_jobs_request_to_yojson request)
      ~shape_name:"VoiceID.ListSpeakerEnrollmentJobs" ~service
      ~output_deserializer:Json_deserializers.list_speaker_enrollment_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_speaker_enrollment_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_speaker_enrollment_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_speaker_enrollment_jobs_request)
          (output : list_speaker_enrollment_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_speaker_enrollment_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_speaker_enrollment_jobs_response) =
    match output.job_summaries with Some items -> items | None -> []
end

module ListSpeakers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_speakers_request) -> [])
      ~input_serializer:(fun (request : list_speakers_request) ->
        Json_serializers.list_speakers_request_to_yojson request)
      ~shape_name:"VoiceID.ListSpeakers" ~service
      ~output_deserializer:Json_deserializers.list_speakers_response_of_yojson ~error_deserializer

  let request context (request : list_speakers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_speakers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_speakers_request) (output : list_speakers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_speakers_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_speakers_response) =
    match output.speaker_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"VoiceID.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWatchlists = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : list_watchlists_request) -> [])
      ~input_serializer:(fun (request : list_watchlists_request) ->
        Json_serializers.list_watchlists_request_to_yojson request)
      ~shape_name:"VoiceID.ListWatchlists" ~service
      ~output_deserializer:Json_deserializers.list_watchlists_response_of_yojson ~error_deserializer

  let request context (request : list_watchlists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_watchlists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_watchlists_request) (output : list_watchlists_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_watchlists_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_watchlists_response) =
    match output.watchlist_summaries with Some items -> items | None -> []
end

module OptOutSpeaker = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : opt_out_speaker_request) -> [])
      ~input_serializer:(fun (request : opt_out_speaker_request) ->
        Json_serializers.opt_out_speaker_request_to_yojson request)
      ~shape_name:"VoiceID.OptOutSpeaker" ~service
      ~output_deserializer:Json_deserializers.opt_out_speaker_response_of_yojson ~error_deserializer

  let request context (request : opt_out_speaker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : opt_out_speaker_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFraudsterRegistrationJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_fraudster_registration_job_request) -> [])
      ~input_serializer:(fun (request : start_fraudster_registration_job_request) ->
        Json_serializers.start_fraudster_registration_job_request_to_yojson request)
      ~shape_name:"VoiceID.StartFraudsterRegistrationJob" ~service
      ~output_deserializer:Json_deserializers.start_fraudster_registration_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_fraudster_registration_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_fraudster_registration_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSpeakerEnrollmentJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.voiceid#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_speaker_enrollment_job_request) -> [])
      ~input_serializer:(fun (request : start_speaker_enrollment_job_request) ->
        Json_serializers.start_speaker_enrollment_job_request_to_yojson request)
      ~shape_name:"VoiceID.StartSpeakerEnrollmentJob" ~service
      ~output_deserializer:Json_deserializers.start_speaker_enrollment_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_speaker_enrollment_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_speaker_enrollment_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"VoiceID.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"VoiceID.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWatchlist = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.voiceid#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.voiceid#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.voiceid#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.voiceid#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.voiceid#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.voiceid#ValidationException"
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
      ~endpoint_params:(fun (_ : update_watchlist_request) -> [])
      ~input_serializer:(fun (request : update_watchlist_request) ->
        Json_serializers.update_watchlist_request_to_yojson request)
      ~shape_name:"VoiceID.UpdateWatchlist" ~service
      ~output_deserializer:Json_deserializers.update_watchlist_response_of_yojson
      ~error_deserializer

  let request context (request : update_watchlist_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_watchlist_request) =
    Smaws_Lib.Direct.call context operation request
end
