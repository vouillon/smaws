open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AssociateDatasetKmsKey = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `KmsAccessDeniedException _ -> "com.amazonaws.cloudwatch#KmsAccessDeniedException"
    | `KmsKeyDisabledException _ -> "com.amazonaws.cloudwatch#KmsKeyDisabledException"
    | `KmsKeyNotFoundException _ -> "com.amazonaws.cloudwatch#KmsKeyNotFoundException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KmsAccessDeniedException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_access_denied_exception_of_xml
        with
        | Ok s -> `KmsAccessDeniedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KmsKeyDisabledException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_disabled_exception_of_xml
        with
        | Ok s -> `KmsKeyDisabledException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KmsKeyNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_found_exception_of_xml
        with
        | Ok s -> `KmsKeyNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : associate_dataset_kms_key_input) -> [])
      ~input_serializer:(fun (request : associate_dataset_kms_key_input) ->
        associate_dataset_kms_key_input_to_query [] request)
      ~action:"AssociateDatasetKmsKey"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:associate_dataset_kms_key_output_of_xml ~error_deserializer

  let request context (request : associate_dataset_kms_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_dataset_kms_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlarmMuteRule = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_alarm_mute_rule_input) -> [])
      ~input_serializer:(fun (request : delete_alarm_mute_rule_input) ->
        delete_alarm_mute_rule_input_to_query [] request)
      ~action:"DeleteAlarmMuteRule" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_alarm_mute_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alarm_mute_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlarms = struct
  let error_to_string = function
    | `ResourceConflict _ -> "com.amazonaws.cloudwatch#ResourceConflict"
    | `ResourceNotFound _ -> "com.amazonaws.cloudwatch#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_conflict_of_xml
        with
        | Ok s -> `ResourceConflict s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_of_xml
        with
        | Ok s -> `ResourceNotFound s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_alarms_input) -> [])
      ~input_serializer:(fun (request : delete_alarms_input) ->
        delete_alarms_input_to_query [] request)
      ~action:"DeleteAlarms" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_alarms_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alarms_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAnomalyDetector = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_anomaly_detector_input) -> [])
      ~input_serializer:(fun (request : delete_anomaly_detector_input) ->
        delete_anomaly_detector_input_to_query [] request)
      ~action:"DeleteAnomalyDetector"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:delete_anomaly_detector_output_of_xml ~error_deserializer

  let request context (request : delete_anomaly_detector_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_anomaly_detector_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDashboards = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_dashboards_input) -> [])
      ~input_serializer:(fun (request : delete_dashboards_input) ->
        delete_dashboards_input_to_query [] request)
      ~action:"DeleteDashboards" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:delete_dashboards_output_of_xml ~error_deserializer

  let request context (request : delete_dashboards_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dashboards_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInsightRules = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_insight_rules_input) -> [])
      ~input_serializer:(fun (request : delete_insight_rules_input) ->
        delete_insight_rules_input_to_query [] request)
      ~action:"DeleteInsightRules" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:delete_insight_rules_output_of_xml ~error_deserializer

  let request context (request : delete_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMetricStream = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_metric_stream_input) -> [])
      ~input_serializer:(fun (request : delete_metric_stream_input) ->
        delete_metric_stream_input_to_query [] request)
      ~action:"DeleteMetricStream" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:delete_metric_stream_output_of_xml ~error_deserializer

  let request context (request : delete_metric_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_metric_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlarmContributors = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_alarm_contributors_input) -> [])
      ~input_serializer:(fun (request : describe_alarm_contributors_input) ->
        describe_alarm_contributors_input_to_query [] request)
      ~action:"DescribeAlarmContributors"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:describe_alarm_contributors_output_of_xml ~error_deserializer

  let request context (request : describe_alarm_contributors_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_alarm_contributors_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlarmHistory = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_alarm_history_input) -> [])
      ~input_serializer:(fun (request : describe_alarm_history_input) ->
        describe_alarm_history_input_to_query [] request)
      ~action:"DescribeAlarmHistory" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:describe_alarm_history_output_of_xml ~error_deserializer

  let request context (request : describe_alarm_history_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_alarm_history_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlarms = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_alarms_input) -> [])
      ~input_serializer:(fun (request : describe_alarms_input) ->
        describe_alarms_input_to_query [] request)
      ~action:"DescribeAlarms" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:describe_alarms_output_of_xml ~error_deserializer

  let request context (request : describe_alarms_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_alarms_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlarmsForMetric = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_alarms_for_metric_input) -> [])
      ~input_serializer:(fun (request : describe_alarms_for_metric_input) ->
        describe_alarms_for_metric_input_to_query [] request)
      ~action:"DescribeAlarmsForMetric"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:describe_alarms_for_metric_output_of_xml ~error_deserializer

  let request context (request : describe_alarms_for_metric_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_alarms_for_metric_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAnomalyDetectors = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_anomaly_detectors_input) -> [])
      ~input_serializer:(fun (request : describe_anomaly_detectors_input) ->
        describe_anomaly_detectors_input_to_query [] request)
      ~action:"DescribeAnomalyDetectors"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:describe_anomaly_detectors_output_of_xml ~error_deserializer

  let request context (request : describe_anomaly_detectors_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_anomaly_detectors_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInsightRules = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_insight_rules_input) -> [])
      ~input_serializer:(fun (request : describe_insight_rules_input) ->
        describe_insight_rules_input_to_query [] request)
      ~action:"DescribeInsightRules" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:describe_insight_rules_output_of_xml ~error_deserializer

  let request context (request : describe_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAlarmActions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disable_alarm_actions_input) -> [])
      ~input_serializer:(fun (request : disable_alarm_actions_input) ->
        disable_alarm_actions_input_to_query [] request)
      ~action:"DisableAlarmActions" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : disable_alarm_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_alarm_actions_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableInsightRules = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disable_insight_rules_input) -> [])
      ~input_serializer:(fun (request : disable_insight_rules_input) ->
        disable_insight_rules_input_to_query [] request)
      ~action:"DisableInsightRules" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:disable_insight_rules_output_of_xml ~error_deserializer

  let request context (request : disable_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateDatasetKmsKey = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disassociate_dataset_kms_key_input) -> [])
      ~input_serializer:(fun (request : disassociate_dataset_kms_key_input) ->
        disassociate_dataset_kms_key_input_to_query [] request)
      ~action:"DisassociateDatasetKmsKey"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:disassociate_dataset_kms_key_output_of_xml ~error_deserializer

  let request context (request : disassociate_dataset_kms_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_dataset_kms_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAlarmActions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_alarm_actions_input) -> [])
      ~input_serializer:(fun (request : enable_alarm_actions_input) ->
        enable_alarm_actions_input_to_query [] request)
      ~action:"EnableAlarmActions" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : enable_alarm_actions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_alarm_actions_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableInsightRules = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatch#LimitExceededException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : enable_insight_rules_input) -> [])
      ~input_serializer:(fun (request : enable_insight_rules_input) ->
        enable_insight_rules_input_to_query [] request)
      ~action:"EnableInsightRules" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:enable_insight_rules_output_of_xml ~error_deserializer

  let request context (request : enable_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAlarmMuteRule = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_alarm_mute_rule_input) -> [])
      ~input_serializer:(fun (request : get_alarm_mute_rule_input) ->
        get_alarm_mute_rule_input_to_query [] request)
      ~action:"GetAlarmMuteRule" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_alarm_mute_rule_output_of_xml ~error_deserializer

  let request context (request : get_alarm_mute_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_alarm_mute_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDashboard = struct
  let error_to_string = function
    | `DashboardNotFoundError _ -> "com.amazonaws.cloudwatch#DashboardNotFoundError"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:dashboard_not_found_error_of_xml
        with
        | Ok s -> `DashboardNotFoundError s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_dashboard_input) -> [])
      ~input_serializer:(fun (request : get_dashboard_input) ->
        get_dashboard_input_to_query [] request)
      ~action:"GetDashboard" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_dashboard_output_of_xml ~error_deserializer

  let request context (request : get_dashboard_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dashboard_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataset = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_dataset_input) -> [])
      ~input_serializer:(fun (request : get_dataset_input) -> get_dataset_input_to_query [] request)
      ~action:"GetDataset" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:get_dataset_output_of_xml ~error_deserializer

  let request context (request : get_dataset_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dataset_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetInsightRuleReport = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_insight_rule_report_input) -> [])
      ~input_serializer:(fun (request : get_insight_rule_report_input) ->
        get_insight_rule_report_input_to_query [] request)
      ~action:"GetInsightRuleReport" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_insight_rule_report_output_of_xml ~error_deserializer

  let request context (request : get_insight_rule_report_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_insight_rule_report_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMetricData = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_metric_data_input) -> [])
      ~input_serializer:(fun (request : get_metric_data_input) ->
        get_metric_data_input_to_query [] request)
      ~action:"GetMetricData" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_metric_data_output_of_xml ~error_deserializer

  let request context (request : get_metric_data_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_metric_data_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMetricStatistics = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_metric_statistics_input) -> [])
      ~input_serializer:(fun (request : get_metric_statistics_input) ->
        get_metric_statistics_input_to_query [] request)
      ~action:"GetMetricStatistics" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_metric_statistics_output_of_xml ~error_deserializer

  let request context (request : get_metric_statistics_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_metric_statistics_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMetricStream = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_metric_stream_input) -> [])
      ~input_serializer:(fun (request : get_metric_stream_input) ->
        get_metric_stream_input_to_query [] request)
      ~action:"GetMetricStream" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_metric_stream_output_of_xml ~error_deserializer

  let request context (request : get_metric_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_metric_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMetricWidgetImage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_metric_widget_image_input) -> [])
      ~input_serializer:(fun (request : get_metric_widget_image_input) ->
        get_metric_widget_image_input_to_query [] request)
      ~action:"GetMetricWidgetImage" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_metric_widget_image_output_of_xml ~error_deserializer

  let request context (request : get_metric_widget_image_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_metric_widget_image_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOTelEnrichment = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_o_tel_enrichment_input) -> [])
      ~input_serializer:(fun (request : get_o_tel_enrichment_input) ->
        get_o_tel_enrichment_input_to_query [] request)
      ~action:"GetOTelEnrichment" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:get_o_tel_enrichment_output_of_xml ~error_deserializer

  let request context (request : get_o_tel_enrichment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_o_tel_enrichment_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAlarmMuteRules = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_alarm_mute_rules_input) -> [])
      ~input_serializer:(fun (request : list_alarm_mute_rules_input) ->
        list_alarm_mute_rules_input_to_query [] request)
      ~action:"ListAlarmMuteRules" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:list_alarm_mute_rules_output_of_xml ~error_deserializer

  let request context (request : list_alarm_mute_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_alarm_mute_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListDashboards = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_dashboards_input) -> [])
      ~input_serializer:(fun (request : list_dashboards_input) ->
        list_dashboards_input_to_query [] request)
      ~action:"ListDashboards" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:list_dashboards_output_of_xml ~error_deserializer

  let request context (request : list_dashboards_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dashboards_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListManagedInsightRules = struct
  let error_to_string = function
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_managed_insight_rules_input) -> [])
      ~input_serializer:(fun (request : list_managed_insight_rules_input) ->
        list_managed_insight_rules_input_to_query [] request)
      ~action:"ListManagedInsightRules"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:list_managed_insight_rules_output_of_xml ~error_deserializer

  let request context (request : list_managed_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_managed_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListMetricStreams = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidNextToken _ -> "com.amazonaws.cloudwatch#InvalidNextToken"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidNextToken" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_next_token_of_xml
        with
        | Ok s -> `InvalidNextToken s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_metric_streams_input) -> [])
      ~input_serializer:(fun (request : list_metric_streams_input) ->
        list_metric_streams_input_to_query [] request)
      ~action:"ListMetricStreams" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:list_metric_streams_output_of_xml ~error_deserializer

  let request context (request : list_metric_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_metric_streams_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListMetrics = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_metrics_input) -> [])
      ~input_serializer:(fun (request : list_metrics_input) ->
        list_metrics_input_to_query [] request)
      ~action:"ListMetrics" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:list_metrics_output_of_xml ~error_deserializer

  let request context (request : list_metrics_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_metrics_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        list_tags_for_resource_input_to_query [] request)
      ~action:"ListTagsForResource" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:list_tags_for_resource_output_of_xml ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutAlarmMuteRule = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.cloudwatch#LimitExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_alarm_mute_rule_input) -> [])
      ~input_serializer:(fun (request : put_alarm_mute_rule_input) ->
        put_alarm_mute_rule_input_to_query [] request)
      ~action:"PutAlarmMuteRule" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_alarm_mute_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_alarm_mute_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutAnomalyDetector = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatch#LimitExceededException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_anomaly_detector_input) -> [])
      ~input_serializer:(fun (request : put_anomaly_detector_input) ->
        put_anomaly_detector_input_to_query [] request)
      ~action:"PutAnomalyDetector" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:put_anomaly_detector_output_of_xml ~error_deserializer

  let request context (request : put_anomaly_detector_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_anomaly_detector_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutCompositeAlarm = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.cloudwatch#LimitExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_composite_alarm_input) -> [])
      ~input_serializer:(fun (request : put_composite_alarm_input) ->
        put_composite_alarm_input_to_query [] request)
      ~action:"PutCompositeAlarm" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_composite_alarm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_composite_alarm_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutDashboard = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `DashboardInvalidInputError _ -> "com.amazonaws.cloudwatch#DashboardInvalidInputError"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterInput" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:dashboard_invalid_input_error_of_xml
        with
        | Ok s -> `DashboardInvalidInputError s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_dashboard_input) -> [])
      ~input_serializer:(fun (request : put_dashboard_input) ->
        put_dashboard_input_to_query [] request)
      ~action:"PutDashboard" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:put_dashboard_output_of_xml ~error_deserializer

  let request context (request : put_dashboard_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_dashboard_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutInsightRule = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatch#LimitExceededException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LimitExceededException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_exception_of_xml
        with
        | Ok s -> `LimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_insight_rule_input) -> [])
      ~input_serializer:(fun (request : put_insight_rule_input) ->
        put_insight_rule_input_to_query [] request)
      ~action:"PutInsightRule" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:put_insight_rule_output_of_xml ~error_deserializer

  let request context (request : put_insight_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_insight_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutLogAlarm = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.cloudwatch#LimitExceededFault"
    | `ResourceConflict _ -> "com.amazonaws.cloudwatch#ResourceConflict"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceConflict" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_conflict_of_xml
        with
        | Ok s -> `ResourceConflict s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_log_alarm_input) -> [])
      ~input_serializer:(fun (request : put_log_alarm_input) ->
        put_log_alarm_input_to_query [] request)
      ~action:"PutLogAlarm" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_log_alarm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_log_alarm_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutManagedInsightRules = struct
  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_managed_insight_rules_input) -> [])
      ~input_serializer:(fun (request : put_managed_insight_rules_input) ->
        put_managed_insight_rules_input_to_query [] request)
      ~action:"PutManagedInsightRules"
      ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:put_managed_insight_rules_output_of_xml ~error_deserializer

  let request context (request : put_managed_insight_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_managed_insight_rules_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutMetricAlarm = struct
  let error_to_string = function
    | `LimitExceededFault _ -> "com.amazonaws.cloudwatch#LimitExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "LimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:limit_exceeded_fault_of_xml
        with
        | Ok s -> `LimitExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_metric_alarm_input) -> [])
      ~input_serializer:(fun (request : put_metric_alarm_input) ->
        put_metric_alarm_input_to_query [] request)
      ~action:"PutMetricAlarm" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_metric_alarm_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_metric_alarm_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutMetricData = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_metric_data_input) -> [])
      ~input_serializer:(fun (request : put_metric_data_input) ->
        put_metric_data_input_to_query [] request)
      ~action:"PutMetricData" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : put_metric_data_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_metric_data_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutMetricStream = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cloudwatch#ConcurrentModificationException"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.cloudwatch#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModificationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : put_metric_stream_input) -> [])
      ~input_serializer:(fun (request : put_metric_stream_input) ->
        put_metric_stream_input_to_query [] request)
      ~action:"PutMetricStream" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:put_metric_stream_output_of_xml ~error_deserializer

  let request context (request : put_metric_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_metric_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetAlarmState = struct
  let error_to_string = function
    | `InvalidFormatFault _ -> "com.amazonaws.cloudwatch#InvalidFormatFault"
    | `ResourceNotFound _ -> "com.amazonaws.cloudwatch#ResourceNotFound"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidFormat" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_format_fault_of_xml
        with
        | Ok s -> `InvalidFormatFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_of_xml
        with
        | Ok s -> `ResourceNotFound s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_alarm_state_input) -> [])
      ~input_serializer:(fun (request : set_alarm_state_input) ->
        set_alarm_state_input_to_query [] request)
      ~action:"SetAlarmState" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : set_alarm_state_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_alarm_state_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartMetricStreams = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_metric_streams_input) -> [])
      ~input_serializer:(fun (request : start_metric_streams_input) ->
        start_metric_streams_input_to_query [] request)
      ~action:"StartMetricStreams" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:start_metric_streams_output_of_xml ~error_deserializer

  let request context (request : start_metric_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_metric_streams_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartOTelEnrichment = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_o_tel_enrichment_input) -> [])
      ~input_serializer:(fun (request : start_o_tel_enrichment_input) ->
        start_o_tel_enrichment_input_to_query [] request)
      ~action:"StartOTelEnrichment" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:start_o_tel_enrichment_output_of_xml ~error_deserializer

  let request context (request : start_o_tel_enrichment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_o_tel_enrichment_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopMetricStreams = struct
  let error_to_string = function
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `MissingRequiredParameterException _ ->
        "com.amazonaws.cloudwatch#MissingRequiredParameterException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MissingParameter" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:missing_required_parameter_exception_of_xml
        with
        | Ok s -> `MissingRequiredParameterException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : stop_metric_streams_input) -> [])
      ~input_serializer:(fun (request : stop_metric_streams_input) ->
        stop_metric_streams_input_to_query [] request)
      ~action:"StopMetricStreams" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:stop_metric_streams_output_of_xml ~error_deserializer

  let request context (request : stop_metric_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_metric_streams_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopOTelEnrichment = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : stop_o_tel_enrichment_input) -> [])
      ~input_serializer:(fun (request : stop_o_tel_enrichment_input) ->
        stop_o_tel_enrichment_input_to_query [] request)
      ~action:"StopOTelEnrichment" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:stop_o_tel_enrichment_output_of_xml ~error_deserializer

  let request context (request : stop_o_tel_enrichment_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_o_tel_enrichment_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cloudwatch#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModificationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        tag_resource_input_to_query [] request)
      ~action:"TagResource" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/" ~service
      ~output_deserializer:tag_resource_output_of_xml ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.cloudwatch#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.cloudwatch#ConflictException"
    | `InternalServiceFault _ -> "com.amazonaws.cloudwatch#InternalServiceFault"
    | `InvalidParameterValueException _ -> "com.amazonaws.cloudwatch#InvalidParameterValueException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatch#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ConcurrentModificationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:concurrent_modification_exception_of_xml
        with
        | Ok s -> `ConcurrentModificationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ConflictException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:conflict_exception_of_xml
        with
        | Ok s -> `ConflictException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InternalServiceError" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:internal_service_fault_of_xml
        with
        | Ok s -> `InternalServiceFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        untag_resource_input_to_query [] request)
      ~action:"UntagResource" ~xmlNamespace:"http://monitoring.amazonaws.com/doc/2010-08-01/"
      ~service ~output_deserializer:untag_resource_output_of_xml ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end
