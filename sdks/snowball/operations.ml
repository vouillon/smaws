open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception
    | `InvalidAddressException of invalid_address_exception
    | `UnsupportedAddressException of unsupported_address_exception
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `ClusterLimitExceededException of cluster_limit_exceeded_exception
    | `ConflictException of conflict_exception
    | `ReturnShippingLabelAlreadyExistsException of return_shipping_label_already_exists_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | `InvalidAddressException _ -> "com.amazonaws.snowball#InvalidAddressException"
    | `UnsupportedAddressException _ -> "com.amazonaws.snowball#UnsupportedAddressException"
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `ClusterLimitExceededException _ -> "com.amazonaws.snowball#ClusterLimitExceededException"
    | `ConflictException _ -> "com.amazonaws.snowball#ConflictException"
    | `ReturnShippingLabelAlreadyExistsException _ ->
        "com.amazonaws.snowball#ReturnShippingLabelAlreadyExistsException"
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _, "InvalidAddressException" ->
          `InvalidAddressException
            (Json_deserializers.invalid_address_exception_of_yojson tree path)
      | _, "UnsupportedAddressException" ->
          `UnsupportedAddressException
            (Json_deserializers.unsupported_address_exception_of_yojson tree path)
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "ClusterLimitExceededException" ->
          `ClusterLimitExceededException
            (Json_deserializers.cluster_limit_exceeded_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ReturnShippingLabelAlreadyExistsException" ->
          `ReturnShippingLabelAlreadyExistsException
            (Json_deserializers.return_shipping_label_already_exists_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CancelCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_cluster_request) -> [])
      ~input_serializer:(fun (request : cancel_cluster_request) ->
        Json_serializers.cancel_cluster_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CancelCluster" ~service
      ~output_deserializer:Json_deserializers.cancel_cluster_result_of_yojson ~error_deserializer

  let request context (request : cancel_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_job_request) -> [])
      ~input_serializer:(fun (request : cancel_job_request) ->
        Json_serializers.cancel_job_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CancelJob" ~service
      ~output_deserializer:Json_deserializers.cancel_job_result_of_yojson ~error_deserializer

  let request context (request : cancel_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAddress = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidAddressException of invalid_address_exception
    | `UnsupportedAddressException of unsupported_address_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_address_request) -> [])
      ~input_serializer:(fun (request : create_address_request) ->
        Json_serializers.create_address_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CreateAddress" ~service
      ~output_deserializer:Json_deserializers.create_address_result_of_yojson ~error_deserializer

  let request context (request : create_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_request) -> [])
      ~input_serializer:(fun (request : create_cluster_request) ->
        Json_serializers.create_cluster_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CreateCluster" ~service
      ~output_deserializer:Json_deserializers.create_cluster_result_of_yojson ~error_deserializer

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterLimitExceededException of cluster_limit_exceeded_exception
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_job_request) -> [])
      ~input_serializer:(fun (request : create_job_request) ->
        Json_serializers.create_job_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CreateJob" ~service
      ~output_deserializer:Json_deserializers.create_job_result_of_yojson ~error_deserializer

  let request context (request : create_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLongTermPricing = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_long_term_pricing_request) -> [])
      ~input_serializer:(fun (request : create_long_term_pricing_request) ->
        Json_serializers.create_long_term_pricing_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CreateLongTermPricing" ~service
      ~output_deserializer:Json_deserializers.create_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request context (request : create_long_term_pricing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_long_term_pricing_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReturnShippingLabel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `ReturnShippingLabelAlreadyExistsException of return_shipping_label_already_exists_exception
    ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_return_shipping_label_request) -> [])
      ~input_serializer:(fun (request : create_return_shipping_label_request) ->
        Json_serializers.create_return_shipping_label_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.CreateReturnShippingLabel" ~service
      ~output_deserializer:Json_deserializers.create_return_shipping_label_result_of_yojson
      ~error_deserializer

  let request context (request : create_return_shipping_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_return_shipping_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAddress = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_address_request) -> [])
      ~input_serializer:(fun (request : describe_address_request) ->
        Json_serializers.describe_address_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddress" ~service
      ~output_deserializer:Json_deserializers.describe_address_result_of_yojson ~error_deserializer

  let request context (request : describe_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAddresses = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_addresses_request) -> [])
      ~input_serializer:(fun (request : describe_addresses_request) ->
        Json_serializers.describe_addresses_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddresses" ~service
      ~output_deserializer:Json_deserializers.describe_addresses_result_of_yojson
      ~error_deserializer

  let request context (request : describe_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_addresses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_addresses_request) (output : describe_addresses_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_addresses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_addresses_result) =
    match output.addresses with Some items -> items | None -> []
end

module DescribeCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_cluster_request) -> [])
      ~input_serializer:(fun (request : describe_cluster_request) ->
        Json_serializers.describe_cluster_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.DescribeCluster" ~service
      ~output_deserializer:Json_deserializers.describe_cluster_result_of_yojson ~error_deserializer

  let request context (request : describe_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_job_request) -> [])
      ~input_serializer:(fun (request : describe_job_request) ->
        Json_serializers.describe_job_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.DescribeJob" ~service
      ~output_deserializer:Json_deserializers.describe_job_result_of_yojson ~error_deserializer

  let request context (request : describe_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReturnShippingLabel = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_return_shipping_label_request) -> [])
      ~input_serializer:(fun (request : describe_return_shipping_label_request) ->
        Json_serializers.describe_return_shipping_label_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.DescribeReturnShippingLabel" ~service
      ~output_deserializer:Json_deserializers.describe_return_shipping_label_result_of_yojson
      ~error_deserializer

  let request context (request : describe_return_shipping_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_return_shipping_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobManifest = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_manifest_request) -> [])
      ~input_serializer:(fun (request : get_job_manifest_request) ->
        Json_serializers.get_job_manifest_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.GetJobManifest" ~service
      ~output_deserializer:Json_deserializers.get_job_manifest_result_of_yojson ~error_deserializer

  let request context (request : get_job_manifest_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_manifest_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobUnlockCode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_unlock_code_request) -> [])
      ~input_serializer:(fun (request : get_job_unlock_code_request) ->
        Json_serializers.get_job_unlock_code_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.GetJobUnlockCode" ~service
      ~output_deserializer:Json_deserializers.get_job_unlock_code_result_of_yojson
      ~error_deserializer

  let request context (request : get_job_unlock_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_unlock_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSnowballUsage = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_snowball_usage_request) -> [])
      ~input_serializer:(fun (request : get_snowball_usage_request) ->
        Json_serializers.get_snowball_usage_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.GetSnowballUsage" ~service
      ~output_deserializer:Json_deserializers.get_snowball_usage_result_of_yojson
      ~error_deserializer

  let request context (request : get_snowball_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_snowball_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSoftwareUpdates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_software_updates_request) -> [])
      ~input_serializer:(fun (request : get_software_updates_request) ->
        Json_serializers.get_software_updates_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.GetSoftwareUpdates" ~service
      ~output_deserializer:Json_deserializers.get_software_updates_result_of_yojson
      ~error_deserializer

  let request context (request : get_software_updates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_software_updates_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusterJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cluster_jobs_request) -> [])
      ~input_serializer:(fun (request : list_cluster_jobs_request) ->
        Json_serializers.list_cluster_jobs_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListClusterJobs" ~service
      ~output_deserializer:Json_deserializers.list_cluster_jobs_result_of_yojson ~error_deserializer

  let request context (request : list_cluster_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cluster_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cluster_jobs_request) (output : list_cluster_jobs_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cluster_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cluster_jobs_result) =
    match output.job_list_entries with Some items -> items | None -> []
end

module ListClusters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_clusters_request) -> [])
      ~input_serializer:(fun (request : list_clusters_request) ->
        Json_serializers.list_clusters_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListClusters" ~service
      ~output_deserializer:Json_deserializers.list_clusters_result_of_yojson ~error_deserializer

  let request context (request : list_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_clusters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_clusters_request) (output : list_clusters_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_clusters_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_clusters_result) =
    match output.cluster_list_entries with Some items -> items | None -> []
end

module ListCompatibleImages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_compatible_images_request) -> [])
      ~input_serializer:(fun (request : list_compatible_images_request) ->
        Json_serializers.list_compatible_images_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListCompatibleImages" ~service
      ~output_deserializer:Json_deserializers.list_compatible_images_result_of_yojson
      ~error_deserializer

  let request context (request : list_compatible_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compatible_images_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compatible_images_request) (output : list_compatible_images_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compatible_images_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compatible_images_result) =
    match output.compatible_images with Some items -> items | None -> []
end

module ListJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_jobs_request) -> [])
      ~input_serializer:(fun (request : list_jobs_request) ->
        Json_serializers.list_jobs_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListJobs" ~service
      ~output_deserializer:Json_deserializers.list_jobs_result_of_yojson ~error_deserializer

  let request context (request : list_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_jobs_request) (output : list_jobs_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_jobs_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_jobs_result) =
    match output.job_list_entries with Some items -> items | None -> []
end

module ListLongTermPricing = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_long_term_pricing_request) -> [])
      ~input_serializer:(fun (request : list_long_term_pricing_request) ->
        Json_serializers.list_long_term_pricing_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListLongTermPricing" ~service
      ~output_deserializer:Json_deserializers.list_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request context (request : list_long_term_pricing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_long_term_pricing_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_long_term_pricing_request) (output : list_long_term_pricing_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_long_term_pricing_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_long_term_pricing_result) =
    match output.long_term_pricing_entries with Some items -> items | None -> []
end

module ListPickupLocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pickup_locations_request) -> [])
      ~input_serializer:(fun (request : list_pickup_locations_request) ->
        Json_serializers.list_pickup_locations_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListPickupLocations" ~service
      ~output_deserializer:Json_deserializers.list_pickup_locations_result_of_yojson
      ~error_deserializer

  let request context (request : list_pickup_locations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pickup_locations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pickup_locations_request) (output : list_pickup_locations_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pickup_locations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListServiceVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_service_versions_request) -> [])
      ~input_serializer:(fun (request : list_service_versions_request) ->
        Json_serializers.list_service_versions_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.ListServiceVersions" ~service
      ~output_deserializer:Json_deserializers.list_service_versions_result_of_yojson
      ~error_deserializer

  let request context (request : list_service_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_request) -> [])
      ~input_serializer:(fun (request : update_cluster_request) ->
        Json_serializers.update_cluster_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.UpdateCluster" ~service
      ~output_deserializer:Json_deserializers.update_cluster_result_of_yojson ~error_deserializer

  let request context (request : update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterLimitExceededException of cluster_limit_exceeded_exception
    | `Ec2RequestFailedException of ec2_request_failed_exception
    | `InvalidInputCombinationException of invalid_input_combination_exception
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception
    | `KMSRequestFailedException of kms_request_failed_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_job_request) -> [])
      ~input_serializer:(fun (request : update_job_request) ->
        Json_serializers.update_job_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJob" ~service
      ~output_deserializer:Json_deserializers.update_job_result_of_yojson ~error_deserializer

  let request context (request : update_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateJobShipmentState = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidJobStateException of invalid_job_state_exception
    | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_job_shipment_state_request) -> [])
      ~input_serializer:(fun (request : update_job_shipment_state_request) ->
        Json_serializers.update_job_shipment_state_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJobShipmentState" ~service
      ~output_deserializer:Json_deserializers.update_job_shipment_state_result_of_yojson
      ~error_deserializer

  let request context (request : update_job_shipment_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_job_shipment_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLongTermPricing = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidResourceException of invalid_resource_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_long_term_pricing_request) -> [])
      ~input_serializer:(fun (request : update_long_term_pricing_request) ->
        Json_serializers.update_long_term_pricing_request_to_yojson request)
      ~shape_name:"AWSIESnowballJobManagementService.UpdateLongTermPricing" ~service
      ~output_deserializer:Json_deserializers.update_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request context (request : update_long_term_pricing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_long_term_pricing_request) =
    Smaws_Lib.Direct.call context operation request
end
