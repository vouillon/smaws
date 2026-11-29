open Types
open Service_metadata

module AmendBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : amend_benefit_application_input) -> [])
      ~input_serializer:(fun (request : amend_benefit_application_input) ->
        Json_serializers.amend_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.AmendBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.amend_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : amend_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : amend_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateBenefitApplicationResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : associate_benefit_application_resource_input) -> [])
      ~input_serializer:(fun (request : associate_benefit_application_resource_input) ->
        Json_serializers.associate_benefit_application_resource_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.AssociateBenefitApplicationResource" ~service
      ~output_deserializer:
        Json_deserializers.associate_benefit_application_resource_output_of_yojson
      ~error_deserializer

  let request context (request : associate_benefit_application_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_benefit_application_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module CancelBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_benefit_application_input) -> [])
      ~input_serializer:(fun (request : cancel_benefit_application_input) ->
        Json_serializers.cancel_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.CancelBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.cancel_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : cancel_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : create_benefit_application_input) -> [])
      ~input_serializer:(fun (request : create_benefit_application_input) ->
        Json_serializers.create_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.CreateBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.create_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : create_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateBenefitApplicationResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : disassociate_benefit_application_resource_input) -> [])
      ~input_serializer:(fun (request : disassociate_benefit_application_resource_input) ->
        Json_serializers.disassociate_benefit_application_resource_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.DisassociateBenefitApplicationResource" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_benefit_application_resource_output_of_yojson
      ~error_deserializer

  let request context (request : disassociate_benefit_application_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_benefit_application_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBenefit = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : get_benefit_input) -> [])
      ~input_serializer:(fun (request : get_benefit_input) ->
        Json_serializers.get_benefit_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.GetBenefit" ~service
      ~output_deserializer:Json_deserializers.get_benefit_output_of_yojson ~error_deserializer

  let request context (request : get_benefit_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_benefit_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBenefitAllocation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : get_benefit_allocation_input) -> [])
      ~input_serializer:(fun (request : get_benefit_allocation_input) ->
        Json_serializers.get_benefit_allocation_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.GetBenefitAllocation" ~service
      ~output_deserializer:Json_deserializers.get_benefit_allocation_output_of_yojson
      ~error_deserializer

  let request context (request : get_benefit_allocation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_benefit_allocation_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : get_benefit_application_input) -> [])
      ~input_serializer:(fun (request : get_benefit_application_input) ->
        Json_serializers.get_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.GetBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.get_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : get_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListBenefitAllocations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : list_benefit_allocations_input) -> [])
      ~input_serializer:(fun (request : list_benefit_allocations_input) ->
        Json_serializers.list_benefit_allocations_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.ListBenefitAllocations" ~service
      ~output_deserializer:Json_deserializers.list_benefit_allocations_output_of_yojson
      ~error_deserializer

  let request context (request : list_benefit_allocations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_benefit_allocations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_benefit_allocations_input) (output : list_benefit_allocations_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_benefit_allocations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_benefit_allocations_output) =
    match output.benefit_allocation_summaries with Some items -> items | None -> []
end

module ListBenefitApplications = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : list_benefit_applications_input) -> [])
      ~input_serializer:(fun (request : list_benefit_applications_input) ->
        Json_serializers.list_benefit_applications_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.ListBenefitApplications" ~service
      ~output_deserializer:Json_deserializers.list_benefit_applications_output_of_yojson
      ~error_deserializer

  let request context (request : list_benefit_applications_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_benefit_applications_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_benefit_applications_input)
          (output : list_benefit_applications_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_benefit_applications_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_benefit_applications_output) =
    match output.benefit_application_summaries with Some items -> items | None -> []
end

module ListBenefits = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : list_benefits_input) -> [])
      ~input_serializer:(fun (request : list_benefits_input) ->
        Json_serializers.list_benefits_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.ListBenefits" ~service
      ~output_deserializer:Json_deserializers.list_benefits_output_of_yojson ~error_deserializer

  let request context (request : list_benefits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_benefits_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_benefits_input) (output : list_benefits_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_benefits_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_benefits_output) =
    match output.benefit_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~shape_name:"PartnerCentralBenefitsService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RecallBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : recall_benefit_application_input) -> [])
      ~input_serializer:(fun (request : recall_benefit_application_input) ->
        Json_serializers.recall_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.RecallBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.recall_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : recall_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : recall_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : submit_benefit_application_input) -> [])
      ~input_serializer:(fun (request : submit_benefit_application_input) ->
        Json_serializers.submit_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.SubmitBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.submit_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : submit_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralbenefits#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ServiceQuotaExceededException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"PartnerCentralBenefitsService.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.partnercentralbenefits#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("ServiceQuotaExceededException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"PartnerCentralBenefitsService.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBenefitApplication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.partnercentralbenefits#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.partnercentralbenefits#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.partnercentralbenefits#InternalServerException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.partnercentralbenefits#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.partnercentralbenefits#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.partnercentralbenefits#ValidationException"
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
      ~endpoint_params:(fun (_ : update_benefit_application_input) -> [])
      ~input_serializer:(fun (request : update_benefit_application_input) ->
        Json_serializers.update_benefit_application_input_to_yojson request)
      ~shape_name:"PartnerCentralBenefitsService.UpdateBenefitApplication" ~service
      ~output_deserializer:Json_deserializers.update_benefit_application_output_of_yojson
      ~error_deserializer

  let request context (request : update_benefit_application_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_benefit_application_input) =
    Smaws_Lib.Direct.call context operation request
end
