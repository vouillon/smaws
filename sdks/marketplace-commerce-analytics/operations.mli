open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module GenerateDataSet : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (generate_data_set_request, generate_data_set_result, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_data_set_request ->
    (generate_data_set_result, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_data_set_request ->
    ( generate_data_set_result Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Given a data set type and data set publication date, asynchronously publishes the requested \
   data set to the specified S3 bucket and notifies the specified SNS topic once the data is \
   available. Returns a unique request identifier that can be used to correlate requests with \
   notifications from the SNS topic. Data sets will be published in comma-separated values (CSV) \
   format with the file name \\{data_set_type\\}_YYYY-MM-DD.csv. If a file with the same name \
   already exists (e.g. if the same data set is requested twice), the original file will be \
   overwritten by the new file. Requires a Role with an attached permissions policy providing \
   Allow permissions for the following actions: s3:PutObject, s3:GetBucketLocation, \
   sns:GetTopicAttributes, sns:Publish, iam:GetRolePolicy."]

module StartSupportDataExport : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `MarketplaceCommerceAnalyticsException of marketplace_commerce_analytics_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( start_support_data_export_request,
      start_support_data_export_result,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_support_data_export_request ->
    (start_support_data_export_result, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_support_data_export_request ->
    ( start_support_data_export_result Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i This target has been deprecated.} Given a data set type and a from date, asynchronously \
   publishes the requested customer support data to the specified S3 bucket and notifies the \
   specified SNS topic once the data is available. Returns a unique request identifier that can be \
   used to correlate requests with notifications from the SNS topic. Data sets will be published \
   in comma-separated values (CSV) format with the file name \
   \\{data_set_type\\}_YYYY-MM-DD'T'HH-mm-ss'Z'.csv. If a file with the same name already exists \
   (e.g. if the same data set is requested twice), the original file will be overwritten by the \
   new file. Requires a Role with an attached permissions policy providing Allow permissions for \
   the following actions: s3:PutObject, s3:GetBucketLocation, sns:GetTopicAttributes, sns:Publish, \
   iam:GetRolePolicy."]
