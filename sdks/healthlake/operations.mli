open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module CreateFHIRDatastore : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_fhir_datastore_request,
      create_fhir_datastore_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_fhir_datastore_request ->
    (create_fhir_datastore_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_fhir_datastore_request ->
    ( create_fhir_datastore_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Create a FHIR-enabled data store."]

module DeleteFHIRDatastore : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_fhir_datastore_request,
      delete_fhir_datastore_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_fhir_datastore_request ->
    (delete_fhir_datastore_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_fhir_datastore_request ->
    ( delete_fhir_datastore_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Delete a FHIR-enabled data store."]

module DescribeFHIRDatastore : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_fhir_datastore_request,
      describe_fhir_datastore_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_datastore_request ->
    (describe_fhir_datastore_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_datastore_request ->
    ( describe_fhir_datastore_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Get properties for a FHIR-enabled data store."]

module DescribeFHIRExportJob : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_fhir_export_job_request,
      describe_fhir_export_job_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_export_job_request ->
    (describe_fhir_export_job_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_export_job_request ->
    ( describe_fhir_export_job_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Get FHIR export job properties."]

module DescribeFHIRImportJob : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( describe_fhir_import_job_request,
      describe_fhir_import_job_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_import_job_request ->
    (describe_fhir_import_job_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_fhir_import_job_request ->
    ( describe_fhir_import_job_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Get the import job properties to learn more about the job or job progress."]

module ListFHIRDatastores : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_fhir_datastores_request, list_fhir_datastores_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_datastores_request ->
    (list_fhir_datastores_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_datastores_request ->
    ( list_fhir_datastores_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_fhir_datastores_request, list_fhir_datastores_response, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_datastores_request ->
    (list_fhir_datastores_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc
  "List all FHIR-enabled data stores in a user\226\128\153s account, regardless of data store \
   status."]

module ListFHIRExportJobs : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_fhir_export_jobs_request,
      list_fhir_export_jobs_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_export_jobs_request ->
    (list_fhir_export_jobs_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_export_jobs_request ->
    ( list_fhir_export_jobs_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_fhir_export_jobs_request,
      list_fhir_export_jobs_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_export_jobs_request ->
    (list_fhir_export_jobs_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "Lists all FHIR export jobs associated with an account and their statuses."]

module ListFHIRImportJobs : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_fhir_import_jobs_request,
      list_fhir_import_jobs_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_import_jobs_request ->
    (list_fhir_import_jobs_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_import_jobs_request ->
    ( list_fhir_import_jobs_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_fhir_import_jobs_request,
      list_fhir_import_jobs_response,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_fhir_import_jobs_request ->
    (list_fhir_import_jobs_response, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]
end
[@@ocaml.doc "List all FHIR import jobs associated with an account and their statuses."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_tags_for_resource_request,
      list_tags_for_resource_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    (list_tags_for_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a list of all existing tags associated with a data store."]

module StartFHIRExportJob : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( start_fhir_export_job_request,
      start_fhir_export_job_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_fhir_export_job_request ->
    (start_fhir_export_job_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_fhir_export_job_request ->
    ( start_fhir_export_job_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Start a FHIR export job."]

module StartFHIRImportJob : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( start_fhir_import_job_request,
      start_fhir_import_job_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_fhir_import_job_request ->
    (start_fhir_import_job_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_fhir_import_job_request ->
    ( start_fhir_import_job_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Start importing bulk FHIR data into an ACTIVE data store. The import job imports FHIR data \
   found in the {!Types.type-start_fhir_import_job_request.input_data_config} object and stores \
   processing results in the {!Types.type-start_fhir_import_job_request.job_output_data_config} \
   object."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (tag_resource_request, tag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Add a user-specifed key and value tag to a data store."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (untag_resource_request, untag_resource_response, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Remove a user-specifed key and value tag from a data store."]

module UpdateFHIRDatastore : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( update_fhir_datastore_request,
      update_fhir_datastore_response,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_fhir_datastore_request ->
    (update_fhir_datastore_response, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_fhir_datastore_request ->
    ( update_fhir_datastore_response Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Update the properties of a FHIR-enabled data store."]

module Waiters : sig
  val fhir_datastore_active :
    ( describe_fhir_datastore_request,
      describe_fhir_datastore_response,
      [> DescribeFHIRDatastore.errors ] )
    Smaws_Lib.Waiter.t

  val wait_until_fhir_datastore_active :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    describe_fhir_datastore_request ->
    ( ( describe_fhir_datastore_response Smaws_Lib.Response.t,
        ([> DescribeFHIRDatastore.errors ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (describe_fhir_datastore_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [FHIRDatastoreActive] waiter: polls {!module-DescribeFHIRDatastore}, waiting between 60 s \
     and 120 s in between."]

  val fhir_datastore_deleted :
    ( describe_fhir_datastore_request,
      describe_fhir_datastore_response,
      [> DescribeFHIRDatastore.errors ] )
    Smaws_Lib.Waiter.t

  val wait_until_fhir_datastore_deleted :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    describe_fhir_datastore_request ->
    ( ( describe_fhir_datastore_response Smaws_Lib.Response.t,
        ([> DescribeFHIRDatastore.errors ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (describe_fhir_datastore_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [FHIRDatastoreDeleted] waiter: polls {!module-DescribeFHIRDatastore}, waiting between 120 \
     s and 120 s in between."]

  val fhir_export_job_completed :
    ( describe_fhir_export_job_request,
      describe_fhir_export_job_response,
      [> DescribeFHIRExportJob.errors ] )
    Smaws_Lib.Waiter.t

  val wait_until_fhir_export_job_completed :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    describe_fhir_export_job_request ->
    ( ( describe_fhir_export_job_response Smaws_Lib.Response.t,
        ([> DescribeFHIRExportJob.errors ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (describe_fhir_export_job_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [FHIRExportJobCompleted] waiter: polls {!module-DescribeFHIRExportJob}, waiting between \
     120 s and 120 s in between."]

  val fhir_import_job_completed :
    ( describe_fhir_import_job_request,
      describe_fhir_import_job_response,
      [> DescribeFHIRImportJob.errors ] )
    Smaws_Lib.Waiter.t

  val wait_until_fhir_import_job_completed :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    describe_fhir_import_job_request ->
    ( ( describe_fhir_import_job_response Smaws_Lib.Response.t,
        ([> DescribeFHIRImportJob.errors ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (describe_fhir_import_job_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [FHIRImportJobCompleted] waiter: polls {!module-DescribeFHIRImportJob}, waiting between \
     120 s and 120 s in between."]
end
[@@ocaml.doc
  "Waiters: poll an operation until a resource reaches a state (see [Smaws_Lib.Waiter]). \
   [max_wait] is in seconds."]
