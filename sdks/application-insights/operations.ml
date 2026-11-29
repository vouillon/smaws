open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception
    | `AccessDeniedException of access_denied_exception
    | `TagsAlreadyExistException of tags_already_exist_exception
    | `BadRequestException of bad_request_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.applicationinsights#InternalServerException"
    | `ResourceInUseException _ -> "com.amazonaws.applicationinsights#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.applicationinsights#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationinsights#ValidationException"
    | `AccessDeniedException _ -> "com.amazonaws.applicationinsights#AccessDeniedException"
    | `TagsAlreadyExistException _ -> "com.amazonaws.applicationinsights#TagsAlreadyExistException"
    | `BadRequestException _ -> "com.amazonaws.applicationinsights#BadRequestException"
    | `TooManyTagsException _ -> "com.amazonaws.applicationinsights#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "TagsAlreadyExistException" ->
          `TagsAlreadyExistException
            (Json_deserializers.tags_already_exist_exception_of_yojson tree path)
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AddWorkload = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : add_workload_request) -> [])
      ~input_serializer:(fun (request : add_workload_request) ->
        Json_serializers.add_workload_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.AddWorkload" ~service
      ~output_deserializer:Json_deserializers.add_workload_response_of_yojson ~error_deserializer

  let request context (request : add_workload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_workload_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TagsAlreadyExistException of tags_already_exist_exception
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
      ~endpoint_params:(fun (_ : create_application_request) -> [])
      ~input_serializer:(fun (request : create_application_request) ->
        Json_serializers.create_application_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.CreateApplication" ~service
      ~output_deserializer:Json_deserializers.create_application_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateComponent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : create_component_request) -> [])
      ~input_serializer:(fun (request : create_component_request) ->
        Json_serializers.create_component_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.CreateComponent" ~service
      ~output_deserializer:Json_deserializers.create_component_response_of_yojson
      ~error_deserializer

  let request context (request : create_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLogPattern = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : create_log_pattern_request) -> [])
      ~input_serializer:(fun (request : create_log_pattern_request) ->
        Json_serializers.create_log_pattern_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.CreateLogPattern" ~service
      ~output_deserializer:Json_deserializers.create_log_pattern_response_of_yojson
      ~error_deserializer

  let request context (request : create_log_pattern_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_log_pattern_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplication = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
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
      ~endpoint_params:(fun (_ : delete_application_request) -> [])
      ~input_serializer:(fun (request : delete_application_request) ->
        Json_serializers.delete_application_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DeleteApplication" ~service
      ~output_deserializer:Json_deserializers.delete_application_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteComponent = struct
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
      ~endpoint_params:(fun (_ : delete_component_request) -> [])
      ~input_serializer:(fun (request : delete_component_request) ->
        Json_serializers.delete_component_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DeleteComponent" ~service
      ~output_deserializer:Json_deserializers.delete_component_response_of_yojson
      ~error_deserializer

  let request context (request : delete_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLogPattern = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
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
      ~endpoint_params:(fun (_ : delete_log_pattern_request) -> [])
      ~input_serializer:(fun (request : delete_log_pattern_request) ->
        Json_serializers.delete_log_pattern_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DeleteLogPattern" ~service
      ~output_deserializer:Json_deserializers.delete_log_pattern_response_of_yojson
      ~error_deserializer

  let request context (request : delete_log_pattern_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_log_pattern_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplication = struct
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
      ~endpoint_params:(fun (_ : describe_application_request) -> [])
      ~input_serializer:(fun (request : describe_application_request) ->
        Json_serializers.describe_application_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeApplication" ~service
      ~output_deserializer:Json_deserializers.describe_application_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeComponent = struct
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
      ~endpoint_params:(fun (_ : describe_component_request) -> [])
      ~input_serializer:(fun (request : describe_component_request) ->
        Json_serializers.describe_component_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeComponent" ~service
      ~output_deserializer:Json_deserializers.describe_component_response_of_yojson
      ~error_deserializer

  let request context (request : describe_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeComponentConfiguration = struct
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
      ~endpoint_params:(fun (_ : describe_component_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_component_configuration_request) ->
        Json_serializers.describe_component_configuration_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeComponentConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_component_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_component_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_component_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeComponentConfigurationRecommendation = struct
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
      ~endpoint_params:(fun (_ : describe_component_configuration_recommendation_request) -> [])
      ~input_serializer:(fun (request : describe_component_configuration_recommendation_request) ->
        Json_serializers.describe_component_configuration_recommendation_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeComponentConfigurationRecommendation" ~service
      ~output_deserializer:
        Json_deserializers.describe_component_configuration_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : describe_component_configuration_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_component_configuration_recommendation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLogPattern = struct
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
      ~endpoint_params:(fun (_ : describe_log_pattern_request) -> [])
      ~input_serializer:(fun (request : describe_log_pattern_request) ->
        Json_serializers.describe_log_pattern_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeLogPattern" ~service
      ~output_deserializer:Json_deserializers.describe_log_pattern_response_of_yojson
      ~error_deserializer

  let request context (request : describe_log_pattern_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_log_pattern_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeObservation = struct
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
      ~endpoint_params:(fun (_ : describe_observation_request) -> [])
      ~input_serializer:(fun (request : describe_observation_request) ->
        Json_serializers.describe_observation_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeObservation" ~service
      ~output_deserializer:Json_deserializers.describe_observation_response_of_yojson
      ~error_deserializer

  let request context (request : describe_observation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_observation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProblem = struct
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
      ~endpoint_params:(fun (_ : describe_problem_request) -> [])
      ~input_serializer:(fun (request : describe_problem_request) ->
        Json_serializers.describe_problem_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeProblem" ~service
      ~output_deserializer:Json_deserializers.describe_problem_response_of_yojson
      ~error_deserializer

  let request context (request : describe_problem_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_problem_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeProblemObservations = struct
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
      ~endpoint_params:(fun (_ : describe_problem_observations_request) -> [])
      ~input_serializer:(fun (request : describe_problem_observations_request) ->
        Json_serializers.describe_problem_observations_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeProblemObservations" ~service
      ~output_deserializer:Json_deserializers.describe_problem_observations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_problem_observations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_problem_observations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWorkload = struct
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
      ~endpoint_params:(fun (_ : describe_workload_request) -> [])
      ~input_serializer:(fun (request : describe_workload_request) ->
        Json_serializers.describe_workload_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.DescribeWorkload" ~service
      ~output_deserializer:Json_deserializers.describe_workload_response_of_yojson
      ~error_deserializer

  let request context (request : describe_workload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_workload_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplications = struct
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
      ~endpoint_params:(fun (_ : list_applications_request) -> [])
      ~input_serializer:(fun (request : list_applications_request) ->
        Json_serializers.list_applications_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListApplications" ~service
      ~output_deserializer:Json_deserializers.list_applications_response_of_yojson
      ~error_deserializer

  let request context (request : list_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_applications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_applications_request) (output : list_applications_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_applications_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListComponents = struct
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
      ~endpoint_params:(fun (_ : list_components_request) -> [])
      ~input_serializer:(fun (request : list_components_request) ->
        Json_serializers.list_components_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListComponents" ~service
      ~output_deserializer:Json_deserializers.list_components_response_of_yojson ~error_deserializer

  let request context (request : list_components_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_components_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_components_request) (output : list_components_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_components_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListConfigurationHistory = struct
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
      ~endpoint_params:(fun (_ : list_configuration_history_request) -> [])
      ~input_serializer:(fun (request : list_configuration_history_request) ->
        Json_serializers.list_configuration_history_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListConfigurationHistory" ~service
      ~output_deserializer:Json_deserializers.list_configuration_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_configuration_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_configuration_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_configuration_history_request)
          (output : list_configuration_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_configuration_history_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLogPatternSets = struct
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
      ~endpoint_params:(fun (_ : list_log_pattern_sets_request) -> [])
      ~input_serializer:(fun (request : list_log_pattern_sets_request) ->
        Json_serializers.list_log_pattern_sets_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListLogPatternSets" ~service
      ~output_deserializer:Json_deserializers.list_log_pattern_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_log_pattern_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_pattern_sets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_log_pattern_sets_request) (output : list_log_pattern_sets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_log_pattern_sets_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLogPatterns = struct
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
      ~endpoint_params:(fun (_ : list_log_patterns_request) -> [])
      ~input_serializer:(fun (request : list_log_patterns_request) ->
        Json_serializers.list_log_patterns_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListLogPatterns" ~service
      ~output_deserializer:Json_deserializers.list_log_patterns_response_of_yojson
      ~error_deserializer

  let request context (request : list_log_patterns_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_patterns_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_log_patterns_request) (output : list_log_patterns_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_log_patterns_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListProblems = struct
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
      ~endpoint_params:(fun (_ : list_problems_request) -> [])
      ~input_serializer:(fun (request : list_problems_request) ->
        Json_serializers.list_problems_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListProblems" ~service
      ~output_deserializer:Json_deserializers.list_problems_response_of_yojson ~error_deserializer

  let request context (request : list_problems_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_problems_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_problems_request) (output : list_problems_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_problems_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~shape_name:"EC2WindowsBarleyService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkloads = struct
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
      ~endpoint_params:(fun (_ : list_workloads_request) -> [])
      ~input_serializer:(fun (request : list_workloads_request) ->
        Json_serializers.list_workloads_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.ListWorkloads" ~service
      ~output_deserializer:Json_deserializers.list_workloads_response_of_yojson ~error_deserializer

  let request context (request : list_workloads_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workloads_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workloads_request) (output : list_workloads_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workloads_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module RemoveWorkload = struct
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
      ~endpoint_params:(fun (_ : remove_workload_request) -> [])
      ~input_serializer:(fun (request : remove_workload_request) ->
        Json_serializers.remove_workload_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.RemoveWorkload" ~service
      ~output_deserializer:Json_deserializers.remove_workload_response_of_yojson ~error_deserializer

  let request context (request : remove_workload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_workload_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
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
      ~shape_name:"EC2WindowsBarleyService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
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
      ~shape_name:"EC2WindowsBarleyService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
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
      ~endpoint_params:(fun (_ : update_application_request) -> [])
      ~input_serializer:(fun (request : update_application_request) ->
        Json_serializers.update_application_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateApplication" ~service
      ~output_deserializer:Json_deserializers.update_application_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateComponent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : update_component_request) -> [])
      ~input_serializer:(fun (request : update_component_request) ->
        Json_serializers.update_component_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateComponent" ~service
      ~output_deserializer:Json_deserializers.update_component_response_of_yojson
      ~error_deserializer

  let request context (request : update_component_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_component_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateComponentConfiguration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : update_component_configuration_request) -> [])
      ~input_serializer:(fun (request : update_component_configuration_request) ->
        Json_serializers.update_component_configuration_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateComponentConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_component_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_component_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_component_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLogPattern = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceInUseException of resource_in_use_exception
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
      ~endpoint_params:(fun (_ : update_log_pattern_request) -> [])
      ~input_serializer:(fun (request : update_log_pattern_request) ->
        Json_serializers.update_log_pattern_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateLogPattern" ~service
      ~output_deserializer:Json_deserializers.update_log_pattern_response_of_yojson
      ~error_deserializer

  let request context (request : update_log_pattern_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_log_pattern_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProblem = struct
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
      ~endpoint_params:(fun (_ : update_problem_request) -> [])
      ~input_serializer:(fun (request : update_problem_request) ->
        Json_serializers.update_problem_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateProblem" ~service
      ~output_deserializer:Json_deserializers.update_problem_response_of_yojson ~error_deserializer

  let request context (request : update_problem_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_problem_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkload = struct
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
      ~endpoint_params:(fun (_ : update_workload_request) -> [])
      ~input_serializer:(fun (request : update_workload_request) ->
        Json_serializers.update_workload_request_to_yojson request)
      ~shape_name:"EC2WindowsBarleyService.UpdateWorkload" ~service
      ~output_deserializer:Json_deserializers.update_workload_response_of_yojson ~error_deserializer

  let request context (request : update_workload_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workload_request) =
    Smaws_Lib.Direct.call context operation request
end
