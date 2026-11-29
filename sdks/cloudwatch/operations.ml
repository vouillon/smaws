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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_alarm_history_input) (output : describe_alarm_history_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_alarm_history_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_alarm_history_output) =
    match output.alarm_history_items with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_alarms_input) (output : describe_alarms_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_alarms_input) = Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_anomaly_detectors_input)
          (output : describe_anomaly_detectors_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_anomaly_detectors_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_anomaly_detectors_output) =
    match output.anomaly_detectors with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_insight_rules_input) (output : describe_insight_rules_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_insight_rules_input) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_metric_data_input) (output : get_metric_data_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_metric_data_input) = Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_alarm_mute_rules_input) (output : list_alarm_mute_rules_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_alarm_mute_rules_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_alarm_mute_rules_output) =
    match output.alarm_mute_rule_summaries with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dashboards_input) (output : list_dashboards_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dashboards_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dashboards_output) =
    match output.dashboard_entries with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_managed_insight_rules_input)
          (output : list_managed_insight_rules_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_managed_insight_rules_input) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_metric_streams_input) (output : list_metric_streams_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_metric_streams_input) =
    Smaws_Lib.Direct.pages context paginator input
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_metrics_input) (output : list_metrics_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_metrics_input) = Smaws_Lib.Direct.pages context paginator input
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

module Waiters = struct
  let rec jmespath_of_describe_alarms_output (x : describe_alarms_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "LogAlarms",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_alarms v) x.log_alarms );
        ( "MetricAlarms",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_metric_alarms v) x.metric_alarms
        );
        ( "CompositeAlarms",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_composite_alarms v)
            x.composite_alarms );
      ]

  and jmespath_of_log_alarms (x : log_alarms) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_log_alarm v) x)

  and jmespath_of_log_alarm (x : log_alarm) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ActionLogLineRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.action_log_line_role_arn );
        ( "ActionLogLineCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.action_log_line_count );
        ( "EvaluationState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_state v)
            x.evaluation_state );
        ( "StateTransitionedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_transitioned_timestamp );
        ( "TreatMissingData",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.treat_missing_data );
        ( "ComparisonOperator",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_comparison_operator v)
            x.comparison_operator );
        ( "Threshold",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.threshold );
        ( "QueryResultsToAlarm",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.query_results_to_alarm );
        ( "QueryResultsToEvaluate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.query_results_to_evaluate );
        ( "ScheduledQueryConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_scheduled_query_configuration v)
            x.scheduled_query_configuration );
        ( "StateUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_updated_timestamp );
        ( "StateReasonData",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.state_reason_data );
        ( "StateReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.state_reason
        );
        ( "StateValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_state_value v) x.state_value );
        ( "InsufficientDataActions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_list v)
            x.insufficient_data_actions );
        ( "AlarmActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.alarm_actions
        );
        ( "OKActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.ok_actions );
        ( "ActionsEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.actions_enabled
        );
        ( "AlarmConfigurationUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.alarm_configuration_updated_timestamp );
        ( "AlarmDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.alarm_description );
        ( "AlarmArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_arn );
        ( "AlarmName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_name );
      ]

  and jmespath_of_evaluation_state (x : evaluation_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EVALUATION_ERROR -> "EVALUATION_ERROR"
      | EVALUATION_FAILURE -> "EVALUATION_FAILURE"
      | PARTIAL_DATA -> "PARTIAL_DATA"
      | Unknown_value v -> v)

  and jmespath_of_comparison_operator (x : comparison_operator) =
    Smaws_Lib.Jmespath.String
      (match x with
      | GreaterThanUpperThreshold -> "GreaterThanUpperThreshold"
      | LessThanLowerThreshold -> "LessThanLowerThreshold"
      | LessThanLowerOrGreaterThanUpperThreshold -> "LessThanLowerOrGreaterThanUpperThreshold"
      | LessThanOrEqualToThreshold -> "LessThanOrEqualToThreshold"
      | LessThanThreshold -> "LessThanThreshold"
      | GreaterThanThreshold -> "GreaterThanThreshold"
      | GreaterThanOrEqualToThreshold -> "GreaterThanOrEqualToThreshold"
      | Unknown_value v -> v)

  and jmespath_of_scheduled_query_configuration (x : scheduled_query_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ("AggregationExpression", Smaws_Lib.Jmespath.String x.aggregation_expression);
        ("ScheduleConfiguration", jmespath_of_schedule_configuration x.schedule_configuration);
        ("ScheduledQueryRoleARN", Smaws_Lib.Jmespath.String x.scheduled_query_role_ar_n);
        ( "QueryARN",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.query_ar_n );
        ( "LogGroupIdentifiers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_group_identifiers v)
            x.log_group_identifiers );
        ("QueryString", Smaws_Lib.Jmespath.String x.query_string);
      ]

  and jmespath_of_tag_list (x : tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [ ("Value", Smaws_Lib.Jmespath.String x.value); ("Key", Smaws_Lib.Jmespath.String x.key) ]

  and jmespath_of_schedule_configuration (x : schedule_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndTimeOffset",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.end_time_offset );
        ( "StartTimeOffset",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.start_time_offset );
        ("ScheduleExpression", Smaws_Lib.Jmespath.String x.schedule_expression);
      ]

  and jmespath_of_log_group_identifiers (x : log_group_identifiers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_state_value (x : state_value) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INSUFFICIENT_DATA -> "INSUFFICIENT_DATA"
      | ALARM -> "ALARM"
      | OK -> "OK"
      | Unknown_value v -> v)

  and jmespath_of_resource_list (x : resource_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_metric_alarms (x : metric_alarms) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_metric_alarm v) x)

  and jmespath_of_metric_alarm (x : metric_alarm) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EvaluationInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.evaluation_interval );
        ( "EvaluationCriteria",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_criteria v)
            x.evaluation_criteria );
        ( "EvaluationWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_window v)
            x.evaluation_window );
        ( "StateTransitionedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_transitioned_timestamp );
        ( "EvaluationState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_evaluation_state v)
            x.evaluation_state );
        ( "ThresholdMetricId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.threshold_metric_id );
        ( "Metrics",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_metric_data_queries v) x.metrics
        );
        ( "EvaluateLowSampleCountPercentile",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.evaluate_low_sample_count_percentile );
        ( "TreatMissingData",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.treat_missing_data );
        ( "ComparisonOperator",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_comparison_operator v)
            x.comparison_operator );
        ( "Threshold",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.threshold );
        ( "DatapointsToAlarm",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.datapoints_to_alarm );
        ( "EvaluationPeriods",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.evaluation_periods );
        ("Unit", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_standard_unit v) x.unit_);
        ( "Period",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.period
        );
        ( "Dimensions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_dimensions v) x.dimensions );
        ( "ExtendedStatistic",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.extended_statistic );
        ( "Statistic",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_statistic v) x.statistic );
        ( "Namespace",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.namespace );
        ( "MetricName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.metric_name );
        ( "StateUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_updated_timestamp );
        ( "StateReasonData",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.state_reason_data );
        ( "StateReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.state_reason
        );
        ( "StateValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_state_value v) x.state_value );
        ( "InsufficientDataActions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_list v)
            x.insufficient_data_actions );
        ( "AlarmActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.alarm_actions
        );
        ( "OKActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.ok_actions );
        ( "ActionsEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.actions_enabled
        );
        ( "AlarmConfigurationUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.alarm_configuration_updated_timestamp );
        ( "AlarmDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.alarm_description );
        ( "AlarmArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_arn );
        ( "AlarmName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_name );
      ]

  and jmespath_of_evaluation_criteria (x : evaluation_criteria) =
    match x with
    | PromQLCriteria v ->
        Smaws_Lib.Jmespath.Object [ ("PromQLCriteria", jmespath_of_alarm_prom_ql_criteria v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_alarm_prom_ql_criteria (x : alarm_prom_ql_criteria) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RecoveryPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.recovery_period );
        ( "PendingPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.pending_period );
        ("Query", Smaws_Lib.Jmespath.String x.query);
      ]

  and jmespath_of_evaluation_window (x : evaluation_window) =
    match x with
    | SlidingWindow v ->
        Smaws_Lib.Jmespath.Object [ ("SlidingWindow", Smaws_Lib.Jmespath.Object []) ]
    | WallClockWindow v ->
        Smaws_Lib.Jmespath.Object [ ("WallClockWindow", jmespath_of_wall_clock_window v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_wall_clock_window (x : wall_clock_window) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Timezone",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.timezone );
      ]

  and jmespath_of_metric_data_queries (x : metric_data_queries) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_metric_data_query v) x)

  and jmespath_of_metric_data_query (x : metric_data_query) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AccountId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.account_id );
        ( "Period",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.period
        );
        ( "ReturnData",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.return_data );
        ("Label", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.label);
        ( "Expression",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.expression );
        ( "MetricStat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_metric_stat v) x.metric_stat );
        ("Id", Smaws_Lib.Jmespath.String x.id);
      ]

  and jmespath_of_metric_stat (x : metric_stat) =
    Smaws_Lib.Jmespath.Object
      [
        ("Unit", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_standard_unit v) x.unit_);
        ("Stat", Smaws_Lib.Jmespath.String x.stat);
        ("Period", Smaws_Lib.Waiter.Convert.of_int x.period);
        ("Metric", jmespath_of_metric x.metric);
      ]

  and jmespath_of_standard_unit (x : standard_unit) =
    Smaws_Lib.Jmespath.String
      (match x with
      | None_ -> "None"
      | Count_Second -> "Count/Second"
      | Terabits_Second -> "Terabits/Second"
      | Gigabits_Second -> "Gigabits/Second"
      | Megabits_Second -> "Megabits/Second"
      | Kilobits_Second -> "Kilobits/Second"
      | Bits_Second -> "Bits/Second"
      | Terabytes_Second -> "Terabytes/Second"
      | Gigabytes_Second -> "Gigabytes/Second"
      | Megabytes_Second -> "Megabytes/Second"
      | Kilobytes_Second -> "Kilobytes/Second"
      | Bytes_Second -> "Bytes/Second"
      | Count -> "Count"
      | Percent -> "Percent"
      | Terabits -> "Terabits"
      | Gigabits -> "Gigabits"
      | Megabits -> "Megabits"
      | Kilobits -> "Kilobits"
      | Bits -> "Bits"
      | Terabytes -> "Terabytes"
      | Gigabytes -> "Gigabytes"
      | Megabytes -> "Megabytes"
      | Kilobytes -> "Kilobytes"
      | Bytes -> "Bytes"
      | Milliseconds -> "Milliseconds"
      | Microseconds -> "Microseconds"
      | Seconds -> "Seconds"
      | Unknown_value v -> v)

  and jmespath_of_metric (x : metric) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Dimensions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_dimensions v) x.dimensions );
        ( "MetricName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.metric_name );
        ( "Namespace",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.namespace );
      ]

  and jmespath_of_dimensions (x : dimensions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_dimension v) x)

  and jmespath_of_dimension (x : dimension) =
    Smaws_Lib.Jmespath.Object
      [ ("Value", Smaws_Lib.Jmespath.String x.value); ("Name", Smaws_Lib.Jmespath.String x.name) ]

  and jmespath_of_statistic (x : statistic) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Maximum -> "Maximum"
      | Minimum -> "Minimum"
      | Sum -> "Sum"
      | Average -> "Average"
      | SampleCount -> "SampleCount"
      | Unknown_value v -> v)

  and jmespath_of_composite_alarms (x : composite_alarms) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_composite_alarm v) x)

  and jmespath_of_composite_alarm (x : composite_alarm) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ActionsSuppressorExtensionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.actions_suppressor_extension_period );
        ( "ActionsSuppressorWaitPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.actions_suppressor_wait_period );
        ( "ActionsSuppressor",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.actions_suppressor );
        ( "ActionsSuppressedReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.actions_suppressed_reason );
        ( "ActionsSuppressedBy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_actions_suppressed_by v)
            x.actions_suppressed_by );
        ( "StateTransitionedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_transitioned_timestamp );
        ( "StateValue",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_state_value v) x.state_value );
        ( "StateUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.state_updated_timestamp );
        ( "StateReasonData",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.state_reason_data );
        ( "StateReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.state_reason
        );
        ( "OKActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.ok_actions );
        ( "InsufficientDataActions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_list v)
            x.insufficient_data_actions );
        ( "AlarmRule",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_rule );
        ( "AlarmName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_name );
        ( "AlarmDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.alarm_description );
        ( "AlarmConfigurationUpdatedTimestamp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.alarm_configuration_updated_timestamp );
        ( "AlarmArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.alarm_arn );
        ( "AlarmActions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resource_list v) x.alarm_actions
        );
        ( "ActionsEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.actions_enabled
        );
      ]

  and jmespath_of_actions_suppressed_by (x : actions_suppressed_by) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Alarm -> "Alarm"
      | ExtensionPeriod -> "ExtensionPeriod"
      | WaitPeriod -> "WaitPeriod"
      | Unknown_value v -> v)

  let alarm_exists =
    {
      Smaws_Lib.Waiter.name = "AlarmExists";
      operation = DescribeAlarms.operation;
      to_jmespath = jmespath_of_describe_alarms_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(MetricAlarms[]) > `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_alarm_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait alarm_exists input

  let composite_alarm_exists =
    {
      Smaws_Lib.Waiter.name = "CompositeAlarmExists";
      operation = DescribeAlarms.operation;
      to_jmespath = jmespath_of_describe_alarms_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(CompositeAlarms[]) > `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_composite_alarm_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait composite_alarm_exists input

  let log_alarm_exists =
    {
      Smaws_Lib.Waiter.name = "LogAlarmExists";
      operation = DescribeAlarms.operation;
      to_jmespath = jmespath_of_describe_alarms_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(LogAlarms[]) > `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_log_alarm_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait log_alarm_exists input

  let alarm_mute_rule_exists =
    {
      Smaws_Lib.Waiter.name = "AlarmMuteRuleExists";
      operation = GetAlarmMuteRule.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
        ];
      min_delay = 5.;
      max_delay = 120.;
    }

  let wait_until_alarm_mute_rule_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait alarm_mute_rule_exists input
end
