open Types
open Service_metadata

module AssociateConfigurationItemsToApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_configuration_items_to_application_request) -> [])
      ~input_serializer:(fun (request : associate_configuration_items_to_application_request) ->
        Json_serializers.associate_configuration_items_to_application_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.AssociateConfigurationItemsToApplication" ~service
      ~output_deserializer:
        Json_deserializers.associate_configuration_items_to_application_response_of_yojson
      ~error_deserializer

  let request context (request : associate_configuration_items_to_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_configuration_items_to_application_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteAgents = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_agents_request) -> [])
      ~input_serializer:(fun (request : batch_delete_agents_request) ->
        Json_serializers.batch_delete_agents_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.BatchDeleteAgents" ~service
      ~output_deserializer:Json_deserializers.batch_delete_agents_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_agents_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteImportData = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_import_data_request) -> [])
      ~input_serializer:(fun (request : batch_delete_import_data_request) ->
        Json_serializers.batch_delete_import_data_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.BatchDeleteImportData" ~service
      ~output_deserializer:Json_deserializers.batch_delete_import_data_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_import_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_import_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_request) -> [])
      ~input_serializer:(fun (request : create_application_request) ->
        Json_serializers.create_application_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.CreateApplication" ~service
      ~output_deserializer:Json_deserializers.create_application_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTags = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_tags_request) -> [])
      ~input_serializer:(fun (request : create_tags_request) ->
        Json_serializers.create_tags_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.CreateTags" ~service
      ~output_deserializer:Json_deserializers.create_tags_response_of_yojson ~error_deserializer

  let request context (request : create_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplications = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_applications_request) -> [])
      ~input_serializer:(fun (request : delete_applications_request) ->
        Json_serializers.delete_applications_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DeleteApplications" ~service
      ~output_deserializer:Json_deserializers.delete_applications_response_of_yojson
      ~error_deserializer

  let request context (request : delete_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_applications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tags_request) -> [])
      ~input_serializer:(fun (request : delete_tags_request) ->
        Json_serializers.delete_tags_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DeleteTags" ~service
      ~output_deserializer:Json_deserializers.delete_tags_response_of_yojson ~error_deserializer

  let request context (request : delete_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAgents = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_agents_request) -> [])
      ~input_serializer:(fun (request : describe_agents_request) ->
        Json_serializers.describe_agents_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeAgents" ~service
      ~output_deserializer:Json_deserializers.describe_agents_response_of_yojson ~error_deserializer

  let request context (request : describe_agents_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_agents_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_agents_request) (output : describe_agents_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_agents_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_agents_response) =
    match output.agents_info with Some items -> items | None -> []
end

module DescribeBatchDeleteConfigurationTask = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_batch_delete_configuration_task_request) -> [])
      ~input_serializer:(fun (request : describe_batch_delete_configuration_task_request) ->
        Json_serializers.describe_batch_delete_configuration_task_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeBatchDeleteConfigurationTask" ~service
      ~output_deserializer:
        Json_deserializers.describe_batch_delete_configuration_task_response_of_yojson
      ~error_deserializer

  let request context (request : describe_batch_delete_configuration_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_batch_delete_configuration_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurations = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_configurations_request) -> [])
      ~input_serializer:(fun (request : describe_configurations_request) ->
        Json_serializers.describe_configurations_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeConfigurations" ~service
      ~output_deserializer:Json_deserializers.describe_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContinuousExports = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_continuous_exports_request) -> [])
      ~input_serializer:(fun (request : describe_continuous_exports_request) ->
        Json_serializers.describe_continuous_exports_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeContinuousExports" ~service
      ~output_deserializer:Json_deserializers.describe_continuous_exports_response_of_yojson
      ~error_deserializer

  let request context (request : describe_continuous_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_continuous_exports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_continuous_exports_request)
          (output : describe_continuous_exports_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_continuous_exports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_continuous_exports_response) =
    match output.descriptions with Some items -> items | None -> []
end

module DescribeExportConfigurations = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_export_configurations_request) -> [])
      ~input_serializer:(fun (request : describe_export_configurations_request) ->
        Json_serializers.describe_export_configurations_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeExportConfigurations" ~service
      ~output_deserializer:Json_deserializers.describe_export_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_export_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_export_configurations_request)
          (output : describe_export_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_export_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_export_configurations_response) =
    match output.exports_info with Some items -> items | None -> []
end

module DescribeExportTasks = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_export_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_export_tasks_request) ->
        Json_serializers.describe_export_tasks_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeExportTasks" ~service
      ~output_deserializer:Json_deserializers.describe_export_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_export_tasks_request) (output : describe_export_tasks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_export_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_export_tasks_response) =
    match output.exports_info with Some items -> items | None -> []
end

module DescribeImportTasks = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_import_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_import_tasks_request) ->
        Json_serializers.describe_import_tasks_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeImportTasks" ~service
      ~output_deserializer:Json_deserializers.describe_import_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_import_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_tasks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_import_tasks_request) (output : describe_import_tasks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_import_tasks_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_import_tasks_response) =
    match output.tasks with Some items -> items | None -> []
end

module DescribeTags = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tags_request) -> [])
      ~input_serializer:(fun (request : describe_tags_request) ->
        Json_serializers.describe_tags_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DescribeTags" ~service
      ~output_deserializer:Json_deserializers.describe_tags_response_of_yojson ~error_deserializer

  let request context (request : describe_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tags_request) (output : describe_tags_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_tags_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_tags_response) =
    match output.tags with Some items -> items | None -> []
end

module DisassociateConfigurationItemsFromApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_configuration_items_from_application_request) -> [])
      ~input_serializer:(fun
          (request : disassociate_configuration_items_from_application_request) ->
        Json_serializers.disassociate_configuration_items_from_application_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.DisassociateConfigurationItemsFromApplication"
      ~service
      ~output_deserializer:
        Json_deserializers.disassociate_configuration_items_from_application_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_configuration_items_from_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disassociate_configuration_items_from_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportConfigurations = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.ExportConfigurations" ~service
      ~output_deserializer:Json_deserializers.export_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetDiscoverySummary = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_discovery_summary_request) -> [])
      ~input_serializer:(fun (request : get_discovery_summary_request) ->
        Json_serializers.get_discovery_summary_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.GetDiscoverySummary" ~service
      ~output_deserializer:Json_deserializers.get_discovery_summary_response_of_yojson
      ~error_deserializer

  let request context (request : get_discovery_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_discovery_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListConfigurations = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_configurations_request) -> [])
      ~input_serializer:(fun (request : list_configurations_request) ->
        Json_serializers.list_configurations_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.ListConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_configurations_request) (output : list_configurations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_configurations_response) =
    match output.configurations with Some items -> items | None -> []
end

module ListServerNeighbors = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_server_neighbors_request) -> [])
      ~input_serializer:(fun (request : list_server_neighbors_request) ->
        Json_serializers.list_server_neighbors_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.ListServerNeighbors" ~service
      ~output_deserializer:Json_deserializers.list_server_neighbors_response_of_yojson
      ~error_deserializer

  let request context (request : list_server_neighbors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_server_neighbors_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartBatchDeleteConfigurationTask = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `LimitExceededException _ ->
        "com.amazonaws.applicationdiscoveryservice#LimitExceededException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_batch_delete_configuration_task_request) -> [])
      ~input_serializer:(fun (request : start_batch_delete_configuration_task_request) ->
        Json_serializers.start_batch_delete_configuration_task_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StartBatchDeleteConfigurationTask" ~service
      ~output_deserializer:
        Json_deserializers.start_batch_delete_configuration_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_batch_delete_configuration_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_batch_delete_configuration_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartContinuousExport = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `ConflictErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ConflictErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ResourceInUseException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceInUseException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "ConflictErrorException" ->
          `ConflictErrorException (Json_deserializers.conflict_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_continuous_export_request) -> [])
      ~input_serializer:(fun (request : start_continuous_export_request) ->
        Json_serializers.start_continuous_export_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StartContinuousExport" ~service
      ~output_deserializer:Json_deserializers.start_continuous_export_response_of_yojson
      ~error_deserializer

  let request context (request : start_continuous_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_continuous_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataCollectionByAgentIds = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_data_collection_by_agent_ids_request) -> [])
      ~input_serializer:(fun (request : start_data_collection_by_agent_ids_request) ->
        Json_serializers.start_data_collection_by_agent_ids_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StartDataCollectionByAgentIds" ~service
      ~output_deserializer:Json_deserializers.start_data_collection_by_agent_ids_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_collection_by_agent_ids_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_collection_by_agent_ids_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartExportTask = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_export_task_request) -> [])
      ~input_serializer:(fun (request : start_export_task_request) ->
        Json_serializers.start_export_task_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StartExportTask" ~service
      ~output_deserializer:Json_deserializers.start_export_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_export_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_export_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartImportTask = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ResourceInUseException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceInUseException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_import_task_request) -> [])
      ~input_serializer:(fun (request : start_import_task_request) ->
        Json_serializers.start_import_task_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StartImportTask" ~service
      ~output_deserializer:Json_deserializers.start_import_task_response_of_yojson
      ~error_deserializer

  let request context (request : start_import_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_import_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopContinuousExport = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.applicationdiscoveryservice#OperationNotPermittedException"
    | `ResourceInUseException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceInUseException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationdiscoveryservice#ResourceNotFoundException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "OperationNotPermittedException" ->
          `OperationNotPermittedException
            (Json_deserializers.operation_not_permitted_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_continuous_export_request) -> [])
      ~input_serializer:(fun (request : stop_continuous_export_request) ->
        Json_serializers.stop_continuous_export_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StopContinuousExport" ~service
      ~output_deserializer:Json_deserializers.stop_continuous_export_response_of_yojson
      ~error_deserializer

  let request context (request : stop_continuous_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_continuous_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopDataCollectionByAgentIds = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_data_collection_by_agent_ids_request) -> [])
      ~input_serializer:(fun (request : stop_data_collection_by_agent_ids_request) ->
        Json_serializers.stop_data_collection_by_agent_ids_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.StopDataCollectionByAgentIds" ~service
      ~output_deserializer:Json_deserializers.stop_data_collection_by_agent_ids_response_of_yojson
      ~error_deserializer

  let request context (request : stop_data_collection_by_agent_ids_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_data_collection_by_agent_ids_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
  let error_to_string = function
    | `AuthorizationErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#AuthorizationErrorException"
    | `HomeRegionNotSetException _ ->
        "com.amazonaws.applicationdiscoveryservice#HomeRegionNotSetException"
    | `InvalidParameterException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.applicationdiscoveryservice#InvalidParameterValueException"
    | `ServerInternalErrorException _ ->
        "com.amazonaws.applicationdiscoveryservice#ServerInternalErrorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AuthorizationErrorException" ->
          `AuthorizationErrorException
            (Json_deserializers.authorization_error_exception_of_yojson tree path)
      | _, "HomeRegionNotSetException" ->
          `HomeRegionNotSetException
            (Json_deserializers.home_region_not_set_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServerInternalErrorException" ->
          `ServerInternalErrorException
            (Json_deserializers.server_internal_error_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_application_request) -> [])
      ~input_serializer:(fun (request : update_application_request) ->
        Json_serializers.update_application_request_to_yojson request)
      ~shape_name:"AWSPoseidonService_V2015_11_01.UpdateApplication" ~service
      ~output_deserializer:Json_deserializers.update_application_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_request) =
    Smaws_Lib.Direct.call context operation request
end
