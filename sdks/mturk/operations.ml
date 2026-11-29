open Types
open Service_metadata

module AcceptQualificationRequest = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_qualification_request_request) -> [])
      ~input_serializer:(fun (request : accept_qualification_request_request) ->
        Json_serializers.accept_qualification_request_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.AcceptQualificationRequest" ~service
      ~output_deserializer:Json_deserializers.accept_qualification_request_response_of_yojson
      ~error_deserializer

  let request context (request : accept_qualification_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_qualification_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module ApproveAssignment = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : approve_assignment_request) -> [])
      ~input_serializer:(fun (request : approve_assignment_request) ->
        Json_serializers.approve_assignment_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ApproveAssignment" ~service
      ~output_deserializer:Json_deserializers.approve_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : approve_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : approve_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateQualificationWithWorker = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_qualification_with_worker_request) -> [])
      ~input_serializer:(fun (request : associate_qualification_with_worker_request) ->
        Json_serializers.associate_qualification_with_worker_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.AssociateQualificationWithWorker" ~service
      ~output_deserializer:Json_deserializers.associate_qualification_with_worker_response_of_yojson
      ~error_deserializer

  let request context (request : associate_qualification_with_worker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_qualification_with_worker_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAdditionalAssignmentsForHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_additional_assignments_for_hit_request) -> [])
      ~input_serializer:(fun (request : create_additional_assignments_for_hit_request) ->
        Json_serializers.create_additional_assignments_for_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateAdditionalAssignmentsForHIT" ~service
      ~output_deserializer:
        Json_deserializers.create_additional_assignments_for_hit_response_of_yojson
      ~error_deserializer

  let request context (request : create_additional_assignments_for_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_additional_assignments_for_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hit_request) -> [])
      ~input_serializer:(fun (request : create_hit_request) ->
        Json_serializers.create_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateHIT" ~service
      ~output_deserializer:Json_deserializers.create_hit_response_of_yojson ~error_deserializer

  let request context (request : create_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHITType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hit_type_request) -> [])
      ~input_serializer:(fun (request : create_hit_type_request) ->
        Json_serializers.create_hit_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateHITType" ~service
      ~output_deserializer:Json_deserializers.create_hit_type_response_of_yojson ~error_deserializer

  let request context (request : create_hit_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hit_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHITWithHITType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_hit_with_hit_type_request) -> [])
      ~input_serializer:(fun (request : create_hit_with_hit_type_request) ->
        Json_serializers.create_hit_with_hit_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateHITWithHITType" ~service
      ~output_deserializer:Json_deserializers.create_hit_with_hit_type_response_of_yojson
      ~error_deserializer

  let request context (request : create_hit_with_hit_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_hit_with_hit_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_qualification_type_request) -> [])
      ~input_serializer:(fun (request : create_qualification_type_request) ->
        Json_serializers.create_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateQualificationType" ~service
      ~output_deserializer:Json_deserializers.create_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : create_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkerBlock = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_worker_block_request) -> [])
      ~input_serializer:(fun (request : create_worker_block_request) ->
        Json_serializers.create_worker_block_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.CreateWorkerBlock" ~service
      ~output_deserializer:Json_deserializers.create_worker_block_response_of_yojson
      ~error_deserializer

  let request context (request : create_worker_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_worker_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_hit_request) -> [])
      ~input_serializer:(fun (request : delete_hit_request) ->
        Json_serializers.delete_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.DeleteHIT" ~service
      ~output_deserializer:Json_deserializers.delete_hit_response_of_yojson ~error_deserializer

  let request context (request : delete_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_qualification_type_request) -> [])
      ~input_serializer:(fun (request : delete_qualification_type_request) ->
        Json_serializers.delete_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.DeleteQualificationType" ~service
      ~output_deserializer:Json_deserializers.delete_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : delete_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkerBlock = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_worker_block_request) -> [])
      ~input_serializer:(fun (request : delete_worker_block_request) ->
        Json_serializers.delete_worker_block_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.DeleteWorkerBlock" ~service
      ~output_deserializer:Json_deserializers.delete_worker_block_response_of_yojson
      ~error_deserializer

  let request context (request : delete_worker_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_worker_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateQualificationFromWorker = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_qualification_from_worker_request) -> [])
      ~input_serializer:(fun (request : disassociate_qualification_from_worker_request) ->
        Json_serializers.disassociate_qualification_from_worker_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.DisassociateQualificationFromWorker" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_qualification_from_worker_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_qualification_from_worker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_qualification_from_worker_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccountBalance = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_account_balance_request) -> [])
      ~input_serializer:(fun (request : get_account_balance_request) ->
        Json_serializers.get_account_balance_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetAccountBalance" ~service
      ~output_deserializer:Json_deserializers.get_account_balance_response_of_yojson
      ~error_deserializer

  let request context (request : get_account_balance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_account_balance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAssignment = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_assignment_request) -> [])
      ~input_serializer:(fun (request : get_assignment_request) ->
        Json_serializers.get_assignment_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetAssignment" ~service
      ~output_deserializer:Json_deserializers.get_assignment_response_of_yojson ~error_deserializer

  let request context (request : get_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFileUploadURL = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_file_upload_url_request) -> [])
      ~input_serializer:(fun (request : get_file_upload_url_request) ->
        Json_serializers.get_file_upload_url_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetFileUploadURL" ~service
      ~output_deserializer:Json_deserializers.get_file_upload_url_response_of_yojson
      ~error_deserializer

  let request context (request : get_file_upload_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_file_upload_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_hit_request) -> [])
      ~input_serializer:(fun (request : get_hit_request) ->
        Json_serializers.get_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetHIT" ~service
      ~output_deserializer:Json_deserializers.get_hit_response_of_yojson ~error_deserializer

  let request context (request : get_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQualificationScore = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_qualification_score_request) -> [])
      ~input_serializer:(fun (request : get_qualification_score_request) ->
        Json_serializers.get_qualification_score_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetQualificationScore" ~service
      ~output_deserializer:Json_deserializers.get_qualification_score_response_of_yojson
      ~error_deserializer

  let request context (request : get_qualification_score_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_qualification_score_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_qualification_type_request) -> [])
      ~input_serializer:(fun (request : get_qualification_type_request) ->
        Json_serializers.get_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.GetQualificationType" ~service
      ~output_deserializer:Json_deserializers.get_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : get_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssignmentsForHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_assignments_for_hit_request) -> [])
      ~input_serializer:(fun (request : list_assignments_for_hit_request) ->
        Json_serializers.list_assignments_for_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListAssignmentsForHIT" ~service
      ~output_deserializer:Json_deserializers.list_assignments_for_hit_response_of_yojson
      ~error_deserializer

  let request context (request : list_assignments_for_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_assignments_for_hit_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_assignments_for_hit_request)
          (output : list_assignments_for_hit_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_assignments_for_hit_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListBonusPayments = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_bonus_payments_request) -> [])
      ~input_serializer:(fun (request : list_bonus_payments_request) ->
        Json_serializers.list_bonus_payments_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListBonusPayments" ~service
      ~output_deserializer:Json_deserializers.list_bonus_payments_response_of_yojson
      ~error_deserializer

  let request context (request : list_bonus_payments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_bonus_payments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_bonus_payments_request) (output : list_bonus_payments_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_bonus_payments_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListHITs = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hi_ts_request) -> [])
      ~input_serializer:(fun (request : list_hi_ts_request) ->
        Json_serializers.list_hi_ts_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListHITs" ~service
      ~output_deserializer:Json_deserializers.list_hi_ts_response_of_yojson ~error_deserializer

  let request context (request : list_hi_ts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hi_ts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_hi_ts_request) (output : list_hi_ts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_hi_ts_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListHITsForQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hi_ts_for_qualification_type_request) -> [])
      ~input_serializer:(fun (request : list_hi_ts_for_qualification_type_request) ->
        Json_serializers.list_hi_ts_for_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListHITsForQualificationType" ~service
      ~output_deserializer:Json_deserializers.list_hi_ts_for_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : list_hi_ts_for_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hi_ts_for_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_hi_ts_for_qualification_type_request)
          (output : list_hi_ts_for_qualification_type_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_hi_ts_for_qualification_type_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListQualificationRequests = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_qualification_requests_request) -> [])
      ~input_serializer:(fun (request : list_qualification_requests_request) ->
        Json_serializers.list_qualification_requests_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListQualificationRequests" ~service
      ~output_deserializer:Json_deserializers.list_qualification_requests_response_of_yojson
      ~error_deserializer

  let request context (request : list_qualification_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_qualification_requests_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_qualification_requests_request)
          (output : list_qualification_requests_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_qualification_requests_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListQualificationTypes = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_qualification_types_request) -> [])
      ~input_serializer:(fun (request : list_qualification_types_request) ->
        Json_serializers.list_qualification_types_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListQualificationTypes" ~service
      ~output_deserializer:Json_deserializers.list_qualification_types_response_of_yojson
      ~error_deserializer

  let request context (request : list_qualification_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_qualification_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_qualification_types_request)
          (output : list_qualification_types_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_qualification_types_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListReviewableHITs = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_reviewable_hi_ts_request) -> [])
      ~input_serializer:(fun (request : list_reviewable_hi_ts_request) ->
        Json_serializers.list_reviewable_hi_ts_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListReviewableHITs" ~service
      ~output_deserializer:Json_deserializers.list_reviewable_hi_ts_response_of_yojson
      ~error_deserializer

  let request context (request : list_reviewable_hi_ts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_reviewable_hi_ts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_reviewable_hi_ts_request) (output : list_reviewable_hi_ts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_reviewable_hi_ts_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListReviewPolicyResultsForHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_review_policy_results_for_hit_request) -> [])
      ~input_serializer:(fun (request : list_review_policy_results_for_hit_request) ->
        Json_serializers.list_review_policy_results_for_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListReviewPolicyResultsForHIT" ~service
      ~output_deserializer:Json_deserializers.list_review_policy_results_for_hit_response_of_yojson
      ~error_deserializer

  let request context (request : list_review_policy_results_for_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_review_policy_results_for_hit_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_review_policy_results_for_hit_request)
          (output : list_review_policy_results_for_hit_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_review_policy_results_for_hit_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListWorkerBlocks = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_worker_blocks_request) -> [])
      ~input_serializer:(fun (request : list_worker_blocks_request) ->
        Json_serializers.list_worker_blocks_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListWorkerBlocks" ~service
      ~output_deserializer:Json_deserializers.list_worker_blocks_response_of_yojson
      ~error_deserializer

  let request context (request : list_worker_blocks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_worker_blocks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_worker_blocks_request) (output : list_worker_blocks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_worker_blocks_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListWorkersWithQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workers_with_qualification_type_request) -> [])
      ~input_serializer:(fun (request : list_workers_with_qualification_type_request) ->
        Json_serializers.list_workers_with_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.ListWorkersWithQualificationType" ~service
      ~output_deserializer:
        Json_deserializers.list_workers_with_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : list_workers_with_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workers_with_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workers_with_qualification_type_request)
          (output : list_workers_with_qualification_type_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workers_with_qualification_type_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module NotifyWorkers = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : notify_workers_request) -> [])
      ~input_serializer:(fun (request : notify_workers_request) ->
        Json_serializers.notify_workers_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.NotifyWorkers" ~service
      ~output_deserializer:Json_deserializers.notify_workers_response_of_yojson ~error_deserializer

  let request context (request : notify_workers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : notify_workers_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectAssignment = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_assignment_request) -> [])
      ~input_serializer:(fun (request : reject_assignment_request) ->
        Json_serializers.reject_assignment_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.RejectAssignment" ~service
      ~output_deserializer:Json_deserializers.reject_assignment_response_of_yojson
      ~error_deserializer

  let request context (request : reject_assignment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_assignment_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectQualificationRequest = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reject_qualification_request_request) -> [])
      ~input_serializer:(fun (request : reject_qualification_request_request) ->
        Json_serializers.reject_qualification_request_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.RejectQualificationRequest" ~service
      ~output_deserializer:Json_deserializers.reject_qualification_request_response_of_yojson
      ~error_deserializer

  let request context (request : reject_qualification_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_qualification_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendBonus = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_bonus_request) -> [])
      ~input_serializer:(fun (request : send_bonus_request) ->
        Json_serializers.send_bonus_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.SendBonus" ~service
      ~output_deserializer:Json_deserializers.send_bonus_response_of_yojson ~error_deserializer

  let request context (request : send_bonus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_bonus_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendTestEventNotification = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : send_test_event_notification_request) -> [])
      ~input_serializer:(fun (request : send_test_event_notification_request) ->
        Json_serializers.send_test_event_notification_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.SendTestEventNotification" ~service
      ~output_deserializer:Json_deserializers.send_test_event_notification_response_of_yojson
      ~error_deserializer

  let request context (request : send_test_event_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_test_event_notification_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateExpirationForHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_expiration_for_hit_request) -> [])
      ~input_serializer:(fun (request : update_expiration_for_hit_request) ->
        Json_serializers.update_expiration_for_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.UpdateExpirationForHIT" ~service
      ~output_deserializer:Json_deserializers.update_expiration_for_hit_response_of_yojson
      ~error_deserializer

  let request context (request : update_expiration_for_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_expiration_for_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHITReviewStatus = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hit_review_status_request) -> [])
      ~input_serializer:(fun (request : update_hit_review_status_request) ->
        Json_serializers.update_hit_review_status_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.UpdateHITReviewStatus" ~service
      ~output_deserializer:Json_deserializers.update_hit_review_status_response_of_yojson
      ~error_deserializer

  let request context (request : update_hit_review_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hit_review_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHITTypeOfHIT = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_hit_type_of_hit_request) -> [])
      ~input_serializer:(fun (request : update_hit_type_of_hit_request) ->
        Json_serializers.update_hit_type_of_hit_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.UpdateHITTypeOfHIT" ~service
      ~output_deserializer:Json_deserializers.update_hit_type_of_hit_response_of_yojson
      ~error_deserializer

  let request context (request : update_hit_type_of_hit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_hit_type_of_hit_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotificationSettings = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notification_settings_request) -> [])
      ~input_serializer:(fun (request : update_notification_settings_request) ->
        Json_serializers.update_notification_settings_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.UpdateNotificationSettings" ~service
      ~output_deserializer:Json_deserializers.update_notification_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_notification_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notification_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateQualificationType = struct
  let error_to_string = function
    | `RequestError _ -> "com.amazonaws.mturk#RequestError"
    | `ServiceFault _ -> "com.amazonaws.mturk#ServiceFault"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "RequestError" -> `RequestError (Json_deserializers.request_error_of_yojson tree path)
      | _, "ServiceFault" -> `ServiceFault (Json_deserializers.service_fault_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_qualification_type_request) -> [])
      ~input_serializer:(fun (request : update_qualification_type_request) ->
        Json_serializers.update_qualification_type_request_to_yojson request)
      ~shape_name:"MTurkRequesterServiceV20170117.UpdateQualificationType" ~service
      ~output_deserializer:Json_deserializers.update_qualification_type_response_of_yojson
      ~error_deserializer

  let request context (request : update_qualification_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_qualification_type_request) =
    Smaws_Lib.Direct.call context operation request
end
