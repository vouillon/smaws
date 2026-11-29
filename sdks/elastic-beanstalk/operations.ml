open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AbortEnvironmentUpdate = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : abort_environment_update_message) -> [])
      ~input_serializer:(fun (request : abort_environment_update_message) ->
        abort_environment_update_message_to_query [] request)
      ~action:"AbortEnvironmentUpdate"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : abort_environment_update_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : abort_environment_update_message) =
    Smaws_Lib.Direct.call context operation request
end

module ApplyEnvironmentManagedAction = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `ManagedActionInvalidStateException _ ->
        "com.amazonaws.elasticbeanstalk#ManagedActionInvalidStateException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ManagedActionInvalidStateException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:managed_action_invalid_state_exception_of_xml
        with
        | Ok s -> `ManagedActionInvalidStateException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : apply_environment_managed_action_request) -> [])
      ~input_serializer:(fun (request : apply_environment_managed_action_request) ->
        apply_environment_managed_action_request_to_query [] request)
      ~action:"ApplyEnvironmentManagedAction"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:apply_environment_managed_action_result_of_xml ~error_deserializer

  let request context (request : apply_environment_managed_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : apply_environment_managed_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateEnvironmentOperationsRole = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : associate_environment_operations_role_message) -> [])
      ~input_serializer:(fun (request : associate_environment_operations_role_message) ->
        associate_environment_operations_role_message_to_query [] request)
      ~action:"AssociateEnvironmentOperationsRole"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : associate_environment_operations_role_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_environment_operations_role_message) =
    Smaws_Lib.Direct.call context operation request
end

module CheckDNSAvailability = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : check_dns_availability_message) -> [])
      ~input_serializer:(fun (request : check_dns_availability_message) ->
        check_dns_availability_message_to_query [] request)
      ~action:"CheckDNSAvailability"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:check_dns_availability_result_message_of_xml ~error_deserializer

  let request context (request : check_dns_availability_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : check_dns_availability_message) =
    Smaws_Lib.Direct.call context operation request
end

module ComposeEnvironments = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyEnvironmentsException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyEnvironmentsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyEnvironmentsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_environments_exception_of_xml
        with
        | Ok s -> `TooManyEnvironmentsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : compose_environments_message) -> [])
      ~input_serializer:(fun (request : compose_environments_message) ->
        compose_environments_message_to_query [] request)
      ~action:"ComposeEnvironments"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_descriptions_message_of_xml ~error_deserializer

  let request context (request : compose_environments_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : compose_environments_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
  let error_to_string = function
    | `TooManyApplicationsException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyApplicationsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TooManyApplicationsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_applications_exception_of_xml
        with
        | Ok s -> `TooManyApplicationsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_application_message) -> [])
      ~input_serializer:(fun (request : create_application_message) ->
        create_application_message_to_query [] request)
      ~action:"CreateApplication"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_description_message_of_xml ~error_deserializer

  let request context (request : create_application_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplicationVersion = struct
  let error_to_string = function
    | `CodeBuildNotInServiceRegionException _ ->
        "com.amazonaws.elasticbeanstalk#CodeBuildNotInServiceRegionException"
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `S3LocationNotInServiceRegionException _ ->
        "com.amazonaws.elasticbeanstalk#S3LocationNotInServiceRegionException"
    | `TooManyApplicationsException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyApplicationsException"
    | `TooManyApplicationVersionsException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyApplicationVersionsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CodeBuildNotInServiceRegionException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:code_build_not_in_service_region_exception_of_xml
        with
        | Ok s -> `CodeBuildNotInServiceRegionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "S3LocationNotInServiceRegionException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:s3_location_not_in_service_region_exception_of_xml
        with
        | Ok s -> `S3LocationNotInServiceRegionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyApplicationsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_applications_exception_of_xml
        with
        | Ok s -> `TooManyApplicationsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyApplicationVersionsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_application_versions_exception_of_xml
        with
        | Ok s -> `TooManyApplicationVersionsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_application_version_message) -> [])
      ~input_serializer:(fun (request : create_application_version_message) ->
        create_application_version_message_to_query [] request)
      ~action:"CreateApplicationVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_version_description_message_of_xml ~error_deserializer

  let request context (request : create_application_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConfigurationTemplate = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | `TooManyConfigurationTemplatesException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyConfigurationTemplatesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyConfigurationTemplatesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_configuration_templates_exception_of_xml
        with
        | Ok s -> `TooManyConfigurationTemplatesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_configuration_template_message) -> [])
      ~input_serializer:(fun (request : create_configuration_template_message) ->
        create_configuration_template_message_to_query [] request)
      ~action:"CreateConfigurationTemplate"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:configuration_settings_description_of_xml ~error_deserializer

  let request context (request : create_configuration_template_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_configuration_template_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEnvironment = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyEnvironmentsException _ ->
        "com.amazonaws.elasticbeanstalk#TooManyEnvironmentsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyEnvironmentsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_environments_exception_of_xml
        with
        | Ok s -> `TooManyEnvironmentsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_environment_message) -> [])
      ~input_serializer:(fun (request : create_environment_message) ->
        create_environment_message_to_query [] request)
      ~action:"CreateEnvironment"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_description_of_xml ~error_deserializer

  let request context (request : create_environment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_environment_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlatformVersion = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyPlatformsException _ -> "com.amazonaws.elasticbeanstalk#TooManyPlatformsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyPlatformsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_platforms_exception_of_xml
        with
        | Ok s -> `TooManyPlatformsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_platform_version_request) -> [])
      ~input_serializer:(fun (request : create_platform_version_request) ->
        create_platform_version_request_to_query [] request)
      ~action:"CreatePlatformVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:create_platform_version_result_of_xml ~error_deserializer

  let request context (request : create_platform_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_platform_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStorageLocation = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `S3SubscriptionRequiredException _ ->
        "com.amazonaws.elasticbeanstalk#S3SubscriptionRequiredException"
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "S3SubscriptionRequiredException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:s3_subscription_required_exception_of_xml
        with
        | Ok s -> `S3SubscriptionRequiredException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"CreateStorageLocation"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:create_storage_location_result_message_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplication = struct
  let error_to_string = function
    | `OperationInProgressException _ ->
        "com.amazonaws.elasticbeanstalk#OperationInProgressException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationInProgressFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_application_message) -> [])
      ~input_serializer:(fun (request : delete_application_message) ->
        delete_application_message_to_query [] request)
      ~action:"DeleteApplication"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_application_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationVersion = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `OperationInProgressException _ ->
        "com.amazonaws.elasticbeanstalk#OperationInProgressException"
    | `S3LocationNotInServiceRegionException _ ->
        "com.amazonaws.elasticbeanstalk#S3LocationNotInServiceRegionException"
    | `SourceBundleDeletionException _ ->
        "com.amazonaws.elasticbeanstalk#SourceBundleDeletionException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "S3LocationNotInServiceRegionException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:s3_location_not_in_service_region_exception_of_xml
        with
        | Ok s -> `S3LocationNotInServiceRegionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SourceBundleDeletionFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_bundle_deletion_exception_of_xml
        with
        | Ok s -> `SourceBundleDeletionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_application_version_message) -> [])
      ~input_serializer:(fun (request : delete_application_version_message) ->
        delete_application_version_message_to_query [] request)
      ~action:"DeleteApplicationVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_application_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConfigurationTemplate = struct
  let error_to_string = function
    | `OperationInProgressException _ ->
        "com.amazonaws.elasticbeanstalk#OperationInProgressException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OperationInProgressFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_configuration_template_message) -> [])
      ~input_serializer:(fun (request : delete_configuration_template_message) ->
        delete_configuration_template_message_to_query [] request)
      ~action:"DeleteConfigurationTemplate"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_configuration_template_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_configuration_template_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEnvironmentConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_environment_configuration_message) -> [])
      ~input_serializer:(fun (request : delete_environment_configuration_message) ->
        delete_environment_configuration_message_to_query [] request)
      ~action:"DeleteEnvironmentConfiguration"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_environment_configuration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_environment_configuration_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePlatformVersion = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `OperationInProgressException _ ->
        "com.amazonaws.elasticbeanstalk#OperationInProgressException"
    | `PlatformVersionStillReferencedException _ ->
        "com.amazonaws.elasticbeanstalk#PlatformVersionStillReferencedException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PlatformVersionStillReferencedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:platform_version_still_referenced_exception_of_xml
        with
        | Ok s -> `PlatformVersionStillReferencedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_platform_version_request) -> [])
      ~input_serializer:(fun (request : delete_platform_version_request) ->
        delete_platform_version_request_to_query [] request)
      ~action:"DeletePlatformVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:delete_platform_version_result_of_xml ~error_deserializer

  let request context (request : delete_platform_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_platform_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAttributes = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"DescribeAccountAttributes"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_account_attributes_result_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_application_versions_message) -> [])
      ~input_serializer:(fun (request : describe_application_versions_message) ->
        describe_application_versions_message_to_query [] request)
      ~action:"DescribeApplicationVersions"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_version_descriptions_message_of_xml ~error_deserializer

  let request context (request : describe_application_versions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_versions_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplications = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_applications_message) -> [])
      ~input_serializer:(fun (request : describe_applications_message) ->
        describe_applications_message_to_query [] request)
      ~action:"DescribeApplications"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_descriptions_message_of_xml ~error_deserializer

  let request context (request : describe_applications_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_applications_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurationOptions = struct
  let error_to_string = function
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_configuration_options_message) -> [])
      ~input_serializer:(fun (request : describe_configuration_options_message) ->
        describe_configuration_options_message_to_query [] request)
      ~action:"DescribeConfigurationOptions"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:configuration_options_description_of_xml ~error_deserializer

  let request context (request : describe_configuration_options_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_options_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurationSettings = struct
  let error_to_string = function
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_configuration_settings_message) -> [])
      ~input_serializer:(fun (request : describe_configuration_settings_message) ->
        describe_configuration_settings_message_to_query [] request)
      ~action:"DescribeConfigurationSettings"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:configuration_settings_descriptions_of_xml ~error_deserializer

  let request context (request : describe_configuration_settings_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_settings_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEnvironmentHealth = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.elasticbeanstalk#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_request_exception_of_xml
        with
        | Ok s -> `InvalidRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_environment_health_request) -> [])
      ~input_serializer:(fun (request : describe_environment_health_request) ->
        describe_environment_health_request_to_query [] request)
      ~action:"DescribeEnvironmentHealth"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_environment_health_result_of_xml ~error_deserializer

  let request context (request : describe_environment_health_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_environment_health_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEnvironmentManagedActionHistory = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_environment_managed_action_history_request) -> [])
      ~input_serializer:(fun (request : describe_environment_managed_action_history_request) ->
        describe_environment_managed_action_history_request_to_query [] request)
      ~action:"DescribeEnvironmentManagedActionHistory"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_environment_managed_action_history_result_of_xml
      ~error_deserializer

  let request context (request : describe_environment_managed_action_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_environment_managed_action_history_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_environment_managed_action_history_request)
          (output : describe_environment_managed_action_history_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_environment_managed_action_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_environment_managed_action_history_result) =
    match output.managed_action_history_items with Some items -> items | None -> []
end

module DescribeEnvironmentManagedActions = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_environment_managed_actions_request) -> [])
      ~input_serializer:(fun (request : describe_environment_managed_actions_request) ->
        describe_environment_managed_actions_request_to_query [] request)
      ~action:"DescribeEnvironmentManagedActions"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_environment_managed_actions_result_of_xml ~error_deserializer

  let request context (request : describe_environment_managed_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_environment_managed_actions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEnvironmentResources = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_environment_resources_message) -> [])
      ~input_serializer:(fun (request : describe_environment_resources_message) ->
        describe_environment_resources_message_to_query [] request)
      ~action:"DescribeEnvironmentResources"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_resource_descriptions_message_of_xml ~error_deserializer

  let request context (request : describe_environment_resources_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_environment_resources_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEnvironments = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_environments_message) -> [])
      ~input_serializer:(fun (request : describe_environments_message) ->
        describe_environments_message_to_query [] request)
      ~action:"DescribeEnvironments"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_descriptions_message_of_xml ~error_deserializer

  let request context (request : describe_environments_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_environments_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEvents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_events_message) -> [])
      ~input_serializer:(fun (request : describe_events_message) ->
        describe_events_message_to_query [] request)
      ~action:"DescribeEvents"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:event_descriptions_message_of_xml ~error_deserializer

  let request context (request : describe_events_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_message) (output : event_descriptions_message) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_events_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : event_descriptions_message) =
    match output.events with Some items -> items | None -> []
end

module DescribeInstancesHealth = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InvalidRequestException _ -> "com.amazonaws.elasticbeanstalk#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRequestException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_request_exception_of_xml
        with
        | Ok s -> `InvalidRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_instances_health_request) -> [])
      ~input_serializer:(fun (request : describe_instances_health_request) ->
        describe_instances_health_request_to_query [] request)
      ~action:"DescribeInstancesHealth"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_instances_health_result_of_xml ~error_deserializer

  let request context (request : describe_instances_health_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instances_health_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePlatformVersion = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_platform_version_request) -> [])
      ~input_serializer:(fun (request : describe_platform_version_request) ->
        describe_platform_version_request_to_query [] request)
      ~action:"DescribePlatformVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:describe_platform_version_result_of_xml ~error_deserializer

  let request context (request : describe_platform_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_platform_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateEnvironmentOperationsRole = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disassociate_environment_operations_role_message) -> [])
      ~input_serializer:(fun (request : disassociate_environment_operations_role_message) ->
        disassociate_environment_operations_role_message_to_query [] request)
      ~action:"DisassociateEnvironmentOperationsRole"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : disassociate_environment_operations_role_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_environment_operations_role_message) =
    Smaws_Lib.Direct.call context operation request
end

module ListAvailableSolutionStacks = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Query_serializers.unit__to_query [] request)
      ~action:"ListAvailableSolutionStacks"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:list_available_solution_stacks_result_message_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module ListPlatformBranches = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_platform_branches_request) -> [])
      ~input_serializer:(fun (request : list_platform_branches_request) ->
        list_platform_branches_request_to_query [] request)
      ~action:"ListPlatformBranches"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:list_platform_branches_result_of_xml ~error_deserializer

  let request context (request : list_platform_branches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_platform_branches_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_platform_branches_request) (output : list_platform_branches_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_platform_branches_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListPlatformVersions = struct
  let error_to_string = function
    | `ElasticBeanstalkServiceException _ ->
        "com.amazonaws.elasticbeanstalk#ElasticBeanstalkServiceException"
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ElasticBeanstalkServiceException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:elastic_beanstalk_service_exception_of_xml
        with
        | Ok s -> `ElasticBeanstalkServiceException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_platform_versions_request) -> [])
      ~input_serializer:(fun (request : list_platform_versions_request) ->
        list_platform_versions_request_to_query [] request)
      ~action:"ListPlatformVersions"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:list_platform_versions_result_of_xml ~error_deserializer

  let request context (request : list_platform_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_platform_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_platform_versions_request) (output : list_platform_versions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_platform_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_platform_versions_result) =
    match output.platform_summary_list with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `ResourceNotFoundException _ -> "com.amazonaws.elasticbeanstalk#ResourceNotFoundException"
    | `ResourceTypeNotSupportedException _ ->
        "com.amazonaws.elasticbeanstalk#ResourceTypeNotSupportedException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceTypeNotSupportedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_type_not_supported_exception_of_xml
        with
        | Ok s -> `ResourceTypeNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_message) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_message) ->
        list_tags_for_resource_message_to_query [] request)
      ~action:"ListTagsForResource"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:resource_tags_description_message_of_xml ~error_deserializer

  let request context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebuildEnvironment = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : rebuild_environment_message) -> [])
      ~input_serializer:(fun (request : rebuild_environment_message) ->
        rebuild_environment_message_to_query [] request)
      ~action:"RebuildEnvironment"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : rebuild_environment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rebuild_environment_message) =
    Smaws_Lib.Direct.call context operation request
end

module RequestEnvironmentInfo = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : request_environment_info_message) -> [])
      ~input_serializer:(fun (request : request_environment_info_message) ->
        request_environment_info_message_to_query [] request)
      ~action:"RequestEnvironmentInfo"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : request_environment_info_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_environment_info_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestartAppServer = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restart_app_server_message) -> [])
      ~input_serializer:(fun (request : restart_app_server_message) ->
        restart_app_server_message_to_query [] request)
      ~action:"RestartAppServer"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : restart_app_server_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restart_app_server_message) =
    Smaws_Lib.Direct.call context operation request
end

module RetrieveEnvironmentInfo = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : retrieve_environment_info_message) -> [])
      ~input_serializer:(fun (request : retrieve_environment_info_message) ->
        retrieve_environment_info_message_to_query [] request)
      ~action:"RetrieveEnvironmentInfo"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:retrieve_environment_info_result_message_of_xml ~error_deserializer

  let request context (request : retrieve_environment_info_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retrieve_environment_info_message) =
    Smaws_Lib.Direct.call context operation request
end

module SwapEnvironmentCNAMEs = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : swap_environment_cnam_es_message) -> [])
      ~input_serializer:(fun (request : swap_environment_cnam_es_message) ->
        swap_environment_cnam_es_message_to_query [] request)
      ~action:"SwapEnvironmentCNAMEs"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : swap_environment_cnam_es_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : swap_environment_cnam_es_message) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateEnvironment = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : terminate_environment_message) -> [])
      ~input_serializer:(fun (request : terminate_environment_message) ->
        terminate_environment_message_to_query [] request)
      ~action:"TerminateEnvironment"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_description_of_xml ~error_deserializer

  let request context (request : terminate_environment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_environment_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_application_message) -> [])
      ~input_serializer:(fun (request : update_application_message) ->
        update_application_message_to_query [] request)
      ~action:"UpdateApplication"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_description_message_of_xml ~error_deserializer

  let request context (request : update_application_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplicationResourceLifecycle = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_application_resource_lifecycle_message) -> [])
      ~input_serializer:(fun (request : update_application_resource_lifecycle_message) ->
        update_application_resource_lifecycle_message_to_query [] request)
      ~action:"UpdateApplicationResourceLifecycle"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_resource_lifecycle_description_message_of_xml
      ~error_deserializer

  let request context (request : update_application_resource_lifecycle_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_resource_lifecycle_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplicationVersion = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_application_version_message) -> [])
      ~input_serializer:(fun (request : update_application_version_message) ->
        update_application_version_message_to_query [] request)
      ~action:"UpdateApplicationVersion"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:application_version_description_message_of_xml ~error_deserializer

  let request context (request : update_application_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConfigurationTemplate = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_configuration_template_message) -> [])
      ~input_serializer:(fun (request : update_configuration_template_message) ->
        update_configuration_template_message_to_query [] request)
      ~action:"UpdateConfigurationTemplate"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:configuration_settings_description_of_xml ~error_deserializer

  let request context (request : update_configuration_template_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_configuration_template_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnvironment = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_environment_message) -> [])
      ~input_serializer:(fun (request : update_environment_message) ->
        update_environment_message_to_query [] request)
      ~action:"UpdateEnvironment"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:environment_description_of_xml ~error_deserializer

  let request context (request : update_environment_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_environment_message) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTagsForResource = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `OperationInProgressException _ ->
        "com.amazonaws.elasticbeanstalk#OperationInProgressException"
    | `ResourceNotFoundException _ -> "com.amazonaws.elasticbeanstalk#ResourceNotFoundException"
    | `ResourceTypeNotSupportedException _ ->
        "com.amazonaws.elasticbeanstalk#ResourceTypeNotSupportedException"
    | `TooManyTagsException _ -> "com.amazonaws.elasticbeanstalk#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationInProgressFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_in_progress_exception_of_xml
        with
        | Ok s -> `OperationInProgressException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceTypeNotSupportedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_type_not_supported_exception_of_xml
        with
        | Ok s -> `ResourceTypeNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTagsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_tags_exception_of_xml
        with
        | Ok s -> `TooManyTagsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : update_tags_for_resource_message) -> [])
      ~input_serializer:(fun (request : update_tags_for_resource_message) ->
        update_tags_for_resource_message_to_query [] request)
      ~action:"UpdateTagsForResource"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : update_tags_for_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_tags_for_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ValidateConfigurationSettings = struct
  let error_to_string = function
    | `InsufficientPrivilegesException _ ->
        "com.amazonaws.elasticbeanstalk#InsufficientPrivilegesException"
    | `TooManyBucketsException _ -> "com.amazonaws.elasticbeanstalk#TooManyBucketsException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientPrivilegesException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_privileges_exception_of_xml
        with
        | Ok s -> `InsufficientPrivilegesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyBucketsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_buckets_exception_of_xml
        with
        | Ok s -> `TooManyBucketsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : validate_configuration_settings_message) -> [])
      ~input_serializer:(fun (request : validate_configuration_settings_message) ->
        validate_configuration_settings_message_to_query [] request)
      ~action:"ValidateConfigurationSettings"
      ~xmlNamespace:"http://elasticbeanstalk.amazonaws.com/docs/2010-12-01/" ~service
      ~output_deserializer:configuration_settings_validation_messages_of_xml ~error_deserializer

  let request context (request : validate_configuration_settings_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : validate_configuration_settings_message) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_environment_descriptions_message (x : environment_descriptions_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "Environments",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_descriptions_list v)
            x.environments );
      ]

  and jmespath_of_environment_descriptions_list (x : environment_descriptions_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_environment_description v) x)

  and jmespath_of_environment_description (x : environment_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "OperationsRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.operations_role );
        ( "EnvironmentArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.environment_arn );
        ( "EnvironmentLinks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_links v)
            x.environment_links );
        ("Tier", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_environment_tier v) x.tier);
        ( "Resources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_resources_description v)
            x.resources );
        ( "HealthStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_health_status v)
            x.health_status );
        ( "Health",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_environment_health v) x.health );
        ( "AbortableOperationInProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.abortable_operation_in_progress );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_environment_status v) x.status );
        ( "DateUpdated",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.date_updated );
        ( "DateCreated",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.date_created );
        ("CNAME", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cnam_e);
        ( "EndpointURL",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_ur_l
        );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "TemplateName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.template_name
        );
        ( "PlatformArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.platform_arn
        );
        ( "SolutionStackName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.solution_stack_name );
        ( "VersionLabel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version_label
        );
        ( "ApplicationName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.application_name );
        ( "EnvironmentId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.environment_id
        );
        ( "EnvironmentName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.environment_name );
      ]

  and jmespath_of_environment_links (x : environment_links) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_environment_link v) x)

  and jmespath_of_environment_link (x : environment_link) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EnvironmentName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.environment_name );
        ( "LinkName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.link_name );
      ]

  and jmespath_of_environment_tier (x : environment_tier) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Version",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.version );
        ("Type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_environment_resources_description (x : environment_resources_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LoadBalancer",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_description v)
            x.load_balancer );
      ]

  and jmespath_of_load_balancer_description (x : load_balancer_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Listeners",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_listeners_description v)
            x.listeners );
        ( "Domain",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.domain );
        ( "LoadBalancerName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.load_balancer_name );
      ]

  and jmespath_of_load_balancer_listeners_description (x : load_balancer_listeners_description) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_listener v) x)

  and jmespath_of_listener (x : listener) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Protocol",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.protocol );
      ]

  and jmespath_of_environment_health_status (x : environment_health_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Suspended -> "Suspended"
      | Severe -> "Severe"
      | Degraded -> "Degraded"
      | Warning -> "Warning"
      | Info -> "Info"
      | Ok_ -> "Ok"
      | Pending -> "Pending"
      | Unknown -> "Unknown"
      | NoData -> "NoData"
      | Unknown_value v -> v)

  and jmespath_of_environment_health (x : environment_health) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Grey -> "Grey"
      | Red -> "Red"
      | Yellow -> "Yellow"
      | Green -> "Green"
      | Unknown_value v -> v)

  and jmespath_of_environment_status (x : environment_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Terminated -> "Terminated"
      | Terminating -> "Terminating"
      | Ready -> "Ready"
      | LinkingTo -> "LinkingTo"
      | LinkingFrom -> "LinkingFrom"
      | Updating -> "Updating"
      | Launching -> "Launching"
      | Aborting -> "Aborting"
      | Unknown_value v -> v)

  let environment_exists =
    {
      Smaws_Lib.Waiter.name = "EnvironmentExists";
      operation = DescribeEnvironments.operation;
      to_jmespath = jmespath_of_environment_descriptions_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Ready";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Launching";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_environment_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait environment_exists input

  let environment_terminated =
    {
      Smaws_Lib.Waiter.name = "EnvironmentTerminated";
      operation = DescribeEnvironments.operation;
      to_jmespath = jmespath_of_environment_descriptions_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Terminated";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Terminating";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_environment_terminated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait environment_terminated input

  let environment_updated =
    {
      Smaws_Lib.Waiter.name = "EnvironmentUpdated";
      operation = DescribeEnvironments.operation;
      to_jmespath = jmespath_of_environment_descriptions_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Ready";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Environments[].Status";
                  expected = "Updating";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 20.;
      max_delay = 120.;
    }

  let wait_until_environment_updated context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait environment_updated input
end
