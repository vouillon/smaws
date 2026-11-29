open Types
open Service_metadata

module BatchCreateBillScenarioCommitmentModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_create_bill_scenario_commitment_modification_request) -> [])
      ~input_serializer:(fun
          (request : batch_create_bill_scenario_commitment_modification_request) ->
        Json_serializers.batch_create_bill_scenario_commitment_modification_request_to_yojson
          request)
      ~shape_name:"AWSBCMPricingCalculator.BatchCreateBillScenarioCommitmentModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_create_bill_scenario_commitment_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_create_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchCreateBillScenarioUsageModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_create_bill_scenario_usage_modification_request) -> [])
      ~input_serializer:(fun (request : batch_create_bill_scenario_usage_modification_request) ->
        Json_serializers.batch_create_bill_scenario_usage_modification_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchCreateBillScenarioUsageModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_create_bill_scenario_usage_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_create_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchCreateWorkloadEstimateUsage = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_create_workload_estimate_usage_request) -> [])
      ~input_serializer:(fun (request : batch_create_workload_estimate_usage_request) ->
        Json_serializers.batch_create_workload_estimate_usage_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchCreateWorkloadEstimateUsage" ~service
      ~output_deserializer:
        Json_deserializers.batch_create_workload_estimate_usage_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_workload_estimate_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_workload_estimate_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteBillScenarioCommitmentModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_bill_scenario_commitment_modification_request) -> [])
      ~input_serializer:(fun
          (request : batch_delete_bill_scenario_commitment_modification_request) ->
        Json_serializers.batch_delete_bill_scenario_commitment_modification_request_to_yojson
          request)
      ~shape_name:"AWSBCMPricingCalculator.BatchDeleteBillScenarioCommitmentModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_delete_bill_scenario_commitment_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_delete_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteBillScenarioUsageModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_bill_scenario_usage_modification_request) -> [])
      ~input_serializer:(fun (request : batch_delete_bill_scenario_usage_modification_request) ->
        Json_serializers.batch_delete_bill_scenario_usage_modification_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchDeleteBillScenarioUsageModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_delete_bill_scenario_usage_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_delete_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteWorkloadEstimateUsage = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_workload_estimate_usage_request) -> [])
      ~input_serializer:(fun (request : batch_delete_workload_estimate_usage_request) ->
        Json_serializers.batch_delete_workload_estimate_usage_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchDeleteWorkloadEstimateUsage" ~service
      ~output_deserializer:
        Json_deserializers.batch_delete_workload_estimate_usage_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_workload_estimate_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_workload_estimate_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdateBillScenarioCommitmentModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_update_bill_scenario_commitment_modification_request) -> [])
      ~input_serializer:(fun
          (request : batch_update_bill_scenario_commitment_modification_request) ->
        Json_serializers.batch_update_bill_scenario_commitment_modification_request_to_yojson
          request)
      ~shape_name:"AWSBCMPricingCalculator.BatchUpdateBillScenarioCommitmentModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_update_bill_scenario_commitment_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_update_bill_scenario_commitment_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdateBillScenarioUsageModification = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_update_bill_scenario_usage_modification_request) -> [])
      ~input_serializer:(fun (request : batch_update_bill_scenario_usage_modification_request) ->
        Json_serializers.batch_update_bill_scenario_usage_modification_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchUpdateBillScenarioUsageModification" ~service
      ~output_deserializer:
        Json_deserializers.batch_update_bill_scenario_usage_modification_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : batch_update_bill_scenario_usage_modification_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdateWorkloadEstimateUsage = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_update_workload_estimate_usage_request) -> [])
      ~input_serializer:(fun (request : batch_update_workload_estimate_usage_request) ->
        Json_serializers.batch_update_workload_estimate_usage_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.BatchUpdateWorkloadEstimateUsage" ~service
      ~output_deserializer:
        Json_deserializers.batch_update_workload_estimate_usage_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_workload_estimate_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_update_workload_estimate_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBillEstimate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_bill_estimate_request) -> [])
      ~input_serializer:(fun (request : create_bill_estimate_request) ->
        Json_serializers.create_bill_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.CreateBillEstimate" ~service
      ~output_deserializer:Json_deserializers.create_bill_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : create_bill_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_bill_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBillScenario = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_bill_scenario_request) -> [])
      ~input_serializer:(fun (request : create_bill_scenario_request) ->
        Json_serializers.create_bill_scenario_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.CreateBillScenario" ~service
      ~output_deserializer:Json_deserializers.create_bill_scenario_response_of_yojson
      ~error_deserializer

  let request context (request : create_bill_scenario_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_bill_scenario_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkloadEstimate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workload_estimate_request) -> [])
      ~input_serializer:(fun (request : create_workload_estimate_request) ->
        Json_serializers.create_workload_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.CreateWorkloadEstimate" ~service
      ~output_deserializer:Json_deserializers.create_workload_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : create_workload_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workload_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBillEstimate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_bill_estimate_request) -> [])
      ~input_serializer:(fun (request : delete_bill_estimate_request) ->
        Json_serializers.delete_bill_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.DeleteBillEstimate" ~service
      ~output_deserializer:Json_deserializers.delete_bill_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : delete_bill_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_bill_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBillScenario = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_bill_scenario_request) -> [])
      ~input_serializer:(fun (request : delete_bill_scenario_request) ->
        Json_serializers.delete_bill_scenario_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.DeleteBillScenario" ~service
      ~output_deserializer:Json_deserializers.delete_bill_scenario_response_of_yojson
      ~error_deserializer

  let request context (request : delete_bill_scenario_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_bill_scenario_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkloadEstimate = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workload_estimate_request) -> [])
      ~input_serializer:(fun (request : delete_workload_estimate_request) ->
        Json_serializers.delete_workload_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.DeleteWorkloadEstimate" ~service
      ~output_deserializer:Json_deserializers.delete_workload_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : delete_workload_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workload_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBillEstimate = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bill_estimate_request) -> [])
      ~input_serializer:(fun (request : get_bill_estimate_request) ->
        Json_serializers.get_bill_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.GetBillEstimate" ~service
      ~output_deserializer:Json_deserializers.get_bill_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : get_bill_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bill_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBillScenario = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_bill_scenario_request) -> [])
      ~input_serializer:(fun (request : get_bill_scenario_request) ->
        Json_serializers.get_bill_scenario_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.GetBillScenario" ~service
      ~output_deserializer:Json_deserializers.get_bill_scenario_response_of_yojson
      ~error_deserializer

  let request context (request : get_bill_scenario_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_bill_scenario_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPreferences = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_preferences_request) -> [])
      ~input_serializer:(fun (request : get_preferences_request) ->
        Json_serializers.get_preferences_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.GetPreferences" ~service
      ~output_deserializer:Json_deserializers.get_preferences_response_of_yojson ~error_deserializer

  let request context (request : get_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkloadEstimate = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workload_estimate_request) -> [])
      ~input_serializer:(fun (request : get_workload_estimate_request) ->
        Json_serializers.get_workload_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.GetWorkloadEstimate" ~service
      ~output_deserializer:Json_deserializers.get_workload_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : get_workload_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workload_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListBillEstimateCommitments = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_estimate_commitments_request) -> [])
      ~input_serializer:(fun (request : list_bill_estimate_commitments_request) ->
        Json_serializers.list_bill_estimate_commitments_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillEstimateCommitments" ~service
      ~output_deserializer:Json_deserializers.list_bill_estimate_commitments_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_estimate_commitments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_estimate_commitments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_estimate_commitments_request)
          (output : list_bill_estimate_commitments_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_estimate_commitments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_estimate_commitments_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillEstimateInputCommitmentModifications = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_estimate_input_commitment_modifications_request) -> [])
      ~input_serializer:(fun
          (request : list_bill_estimate_input_commitment_modifications_request) ->
        Json_serializers.list_bill_estimate_input_commitment_modifications_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillEstimateInputCommitmentModifications" ~service
      ~output_deserializer:
        Json_deserializers.list_bill_estimate_input_commitment_modifications_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_estimate_input_commitment_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_bill_estimate_input_commitment_modifications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_estimate_input_commitment_modifications_request)
          (output : list_bill_estimate_input_commitment_modifications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_estimate_input_commitment_modifications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_estimate_input_commitment_modifications_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillEstimateInputUsageModifications = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_estimate_input_usage_modifications_request) -> [])
      ~input_serializer:(fun (request : list_bill_estimate_input_usage_modifications_request) ->
        Json_serializers.list_bill_estimate_input_usage_modifications_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillEstimateInputUsageModifications" ~service
      ~output_deserializer:
        Json_deserializers.list_bill_estimate_input_usage_modifications_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_estimate_input_usage_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_estimate_input_usage_modifications_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_estimate_input_usage_modifications_request)
          (output : list_bill_estimate_input_usage_modifications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_estimate_input_usage_modifications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_estimate_input_usage_modifications_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillEstimateLineItems = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_estimate_line_items_request) -> [])
      ~input_serializer:(fun (request : list_bill_estimate_line_items_request) ->
        Json_serializers.list_bill_estimate_line_items_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillEstimateLineItems" ~service
      ~output_deserializer:Json_deserializers.list_bill_estimate_line_items_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_estimate_line_items_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_estimate_line_items_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_estimate_line_items_request)
          (output : list_bill_estimate_line_items_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_estimate_line_items_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_estimate_line_items_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillEstimates = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_estimates_request) -> [])
      ~input_serializer:(fun (request : list_bill_estimates_request) ->
        Json_serializers.list_bill_estimates_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillEstimates" ~service
      ~output_deserializer:Json_deserializers.list_bill_estimates_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_estimates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_estimates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_estimates_request) (output : list_bill_estimates_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_estimates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_estimates_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillScenarioCommitmentModifications = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_scenario_commitment_modifications_request) -> [])
      ~input_serializer:(fun (request : list_bill_scenario_commitment_modifications_request) ->
        Json_serializers.list_bill_scenario_commitment_modifications_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillScenarioCommitmentModifications" ~service
      ~output_deserializer:
        Json_deserializers.list_bill_scenario_commitment_modifications_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_scenario_commitment_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_scenario_commitment_modifications_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_scenario_commitment_modifications_request)
          (output : list_bill_scenario_commitment_modifications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_scenario_commitment_modifications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_scenario_commitment_modifications_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillScenarioUsageModifications = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_scenario_usage_modifications_request) -> [])
      ~input_serializer:(fun (request : list_bill_scenario_usage_modifications_request) ->
        Json_serializers.list_bill_scenario_usage_modifications_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillScenarioUsageModifications" ~service
      ~output_deserializer:
        Json_deserializers.list_bill_scenario_usage_modifications_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_scenario_usage_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_scenario_usage_modifications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_scenario_usage_modifications_request)
          (output : list_bill_scenario_usage_modifications_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_scenario_usage_modifications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_scenario_usage_modifications_response) =
    match output.items with Some items -> items | None -> []
end

module ListBillScenarios = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bill_scenarios_request) -> [])
      ~input_serializer:(fun (request : list_bill_scenarios_request) ->
        Json_serializers.list_bill_scenarios_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListBillScenarios" ~service
      ~output_deserializer:Json_deserializers.list_bill_scenarios_response_of_yojson
      ~error_deserializer

  let request context (request : list_bill_scenarios_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bill_scenarios_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bill_scenarios_request) (output : list_bill_scenarios_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bill_scenarios_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_bill_scenarios_response) =
    match output.items with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWorkloadEstimateUsage = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workload_estimate_usage_request) -> [])
      ~input_serializer:(fun (request : list_workload_estimate_usage_request) ->
        Json_serializers.list_workload_estimate_usage_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListWorkloadEstimateUsage" ~service
      ~output_deserializer:Json_deserializers.list_workload_estimate_usage_response_of_yojson
      ~error_deserializer

  let request context (request : list_workload_estimate_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workload_estimate_usage_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workload_estimate_usage_request)
          (output : list_workload_estimate_usage_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workload_estimate_usage_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workload_estimate_usage_response) =
    match output.items with Some items -> items | None -> []
end

module ListWorkloadEstimates = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workload_estimates_request) -> [])
      ~input_serializer:(fun (request : list_workload_estimates_request) ->
        Json_serializers.list_workload_estimates_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.ListWorkloadEstimates" ~service
      ~output_deserializer:Json_deserializers.list_workload_estimates_response_of_yojson
      ~error_deserializer

  let request context (request : list_workload_estimates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workload_estimates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workload_estimates_request)
          (output : list_workload_estimates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workload_estimates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workload_estimates_response) =
    match output.items with Some items -> items | None -> []
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBillEstimate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bill_estimate_request) -> [])
      ~input_serializer:(fun (request : update_bill_estimate_request) ->
        Json_serializers.update_bill_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.UpdateBillEstimate" ~service
      ~output_deserializer:Json_deserializers.update_bill_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : update_bill_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bill_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBillScenario = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_bill_scenario_request) -> [])
      ~input_serializer:(fun (request : update_bill_scenario_request) ->
        Json_serializers.update_bill_scenario_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.UpdateBillScenario" ~service
      ~output_deserializer:Json_deserializers.update_bill_scenario_response_of_yojson
      ~error_deserializer

  let request context (request : update_bill_scenario_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_bill_scenario_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePreferences = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.bcmpricingcalculator#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_preferences_request) -> [])
      ~input_serializer:(fun (request : update_preferences_request) ->
        Json_serializers.update_preferences_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.UpdatePreferences" ~service
      ~output_deserializer:Json_deserializers.update_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : update_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkloadEstimate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.bcmpricingcalculator#ConflictException"
    | `DataUnavailableException _ -> "com.amazonaws.bcmpricingcalculator#DataUnavailableException"
    | `ResourceNotFoundException _ -> "com.amazonaws.bcmpricingcalculator#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workload_estimate_request) -> [])
      ~input_serializer:(fun (request : update_workload_estimate_request) ->
        Json_serializers.update_workload_estimate_request_to_yojson request)
      ~shape_name:"AWSBCMPricingCalculator.UpdateWorkloadEstimate" ~service
      ~output_deserializer:Json_deserializers.update_workload_estimate_response_of_yojson
      ~error_deserializer

  let request context (request : update_workload_estimate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workload_estimate_request) =
    Smaws_Lib.Direct.call context operation request
end
