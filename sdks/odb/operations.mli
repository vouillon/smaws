open Types

module Errors : sig
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  val error_to_string : t -> string
end
[@@ocaml.doc
  "The errors of the service's operations: the protocol's errors and every error that an operation \
   declares. Each operation narrows it to its own [errors]."]

module AcceptMarketplaceRegistration : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( accept_marketplace_registration_input,
      accept_marketplace_registration_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    accept_marketplace_registration_input ->
    (accept_marketplace_registration_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    accept_marketplace_registration_input ->
    ( accept_marketplace_registration_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Registers the Amazon Web Services Marketplace token for your Amazon Web Services account to \
   activate your Oracle Database\\@Amazon Web Services subscription."]

module AssociateIamRoleToResource : sig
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
    ( associate_iam_role_to_resource_input,
      associate_iam_role_to_resource_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_iam_role_to_resource_input ->
    (associate_iam_role_to_resource_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_iam_role_to_resource_input ->
    ( associate_iam_role_to_resource_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates an Amazon Web Services Identity and Access Management (IAM) service role with a \
   specified resource to enable Amazon Web Services service integration."]

module DisassociateIamRoleFromResource : sig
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
    ( disassociate_iam_role_from_resource_input,
      disassociate_iam_role_from_resource_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_iam_role_from_resource_input ->
    (disassociate_iam_role_from_resource_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_iam_role_from_resource_input ->
    ( disassociate_iam_role_from_resource_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disassociates an Amazon Web Services Identity and Access Management (IAM) service role from a \
   specified resource to disable Amazon Web Services service integration."]

module GetOciOnboardingStatus : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( get_oci_onboarding_status_input,
      get_oci_onboarding_status_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_oci_onboarding_status_input ->
    (get_oci_onboarding_status_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_oci_onboarding_status_input ->
    ( get_oci_onboarding_status_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the tenancy activation link and onboarding status for your Amazon Web Services account."]

module InitializeService : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (initialize_service_input, initialize_service_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    initialize_service_input ->
    (initialize_service_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    initialize_service_input ->
    ( initialize_service_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Initializes the ODB service for the first time in an account."]

module ListAutonomousDatabaseCharacterSets : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_autonomous_database_character_sets_input,
      list_autonomous_database_character_sets_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_character_sets_input ->
    (list_autonomous_database_character_sets_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_character_sets_input ->
    ( list_autonomous_database_character_sets_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_database_character_sets_input,
      list_autonomous_database_character_sets_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_character_sets_input ->
    (list_autonomous_database_character_sets_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items :
    list_autonomous_database_character_sets_output -> autonomous_database_character_set_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the available character sets for Autonomous Databases."]

module ListAutonomousDatabaseVersions : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_autonomous_database_versions_input,
      list_autonomous_database_versions_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_versions_input ->
    (list_autonomous_database_versions_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_versions_input ->
    ( list_autonomous_database_versions_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_database_versions_input,
      list_autonomous_database_versions_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_versions_input ->
    (list_autonomous_database_versions_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_database_versions_output -> autonomous_database_version_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the available Oracle Database software versions for Autonomous Databases."]

module ListDbSystemShapes : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_db_system_shapes_input, list_db_system_shapes_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_system_shapes_input ->
    (list_db_system_shapes_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_system_shapes_input ->
    ( list_db_system_shapes_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_db_system_shapes_input, list_db_system_shapes_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_system_shapes_input ->
    (list_db_system_shapes_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_system_shapes_output -> db_system_shape_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the shapes that are available for an Exadata infrastructure."]

module ListGiVersions : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_gi_versions_input, list_gi_versions_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_gi_versions_input ->
    (list_gi_versions_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_gi_versions_input ->
    (list_gi_versions_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator :
    (list_gi_versions_input, list_gi_versions_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_gi_versions_input ->
    (list_gi_versions_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_gi_versions_output -> gi_version_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about Oracle Grid Infrastructure (GI) software versions that are available \
   for a VM cluster for the specified shape."]

module ListSystemVersions : sig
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
    (list_system_versions_input, list_system_versions_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_system_versions_input ->
    (list_system_versions_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_system_versions_input ->
    ( list_system_versions_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_system_versions_input, list_system_versions_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_system_versions_input ->
    (list_system_versions_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_system_versions_output -> system_version_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the system versions that are available for a VM cluster for the \
   specified {!Types.type-list_system_versions_input.gi_version} and \
   {!Types.type-list_system_versions_input.shape}."]

module ListTagsForResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]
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
[@@ocaml.doc "Returns information about the tags applied to this resource."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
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
[@@ocaml.doc "Applies tags to the specified resource."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]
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
[@@ocaml.doc "Removes tags from the specified resource."]

[@@@ocaml.text "{2:resource-autonomousdatabasebackup AutonomousDatabaseBackup}"]

module CreateAutonomousDatabaseBackup : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_autonomous_database_backup_input,
      create_autonomous_database_backup_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_backup_input ->
    (create_autonomous_database_backup_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_backup_input ->
    ( create_autonomous_database_backup_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new backup of the specified Autonomous Database."]

module DeleteAutonomousDatabaseBackup : sig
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
    ( delete_autonomous_database_backup_input,
      delete_autonomous_database_backup_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_autonomous_database_backup_input ->
    (delete_autonomous_database_backup_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_autonomous_database_backup_input ->
    ( delete_autonomous_database_backup_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the specified Autonomous Database backup."]

module GetAutonomousDatabaseBackup : sig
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
    ( get_autonomous_database_backup_input,
      get_autonomous_database_backup_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_backup_input ->
    (get_autonomous_database_backup_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_backup_input ->
    ( get_autonomous_database_backup_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about a specific Autonomous Database backup."]

module ListAutonomousDatabaseBackups : sig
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
    ( list_autonomous_database_backups_input,
      list_autonomous_database_backups_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_backups_input ->
    (list_autonomous_database_backups_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_backups_input ->
    ( list_autonomous_database_backups_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_database_backups_input,
      list_autonomous_database_backups_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_backups_input ->
    (list_autonomous_database_backups_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_database_backups_output -> autonomous_database_backup_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the backups of the specified Autonomous Database."]

module UpdateAutonomousDatabaseBackup : sig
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
    ( update_autonomous_database_backup_input,
      update_autonomous_database_backup_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_autonomous_database_backup_input ->
    (update_autonomous_database_backup_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_autonomous_database_backup_input ->
    ( update_autonomous_database_backup_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates the properties of an Autonomous Database backup."]

[@@@ocaml.text "{2:resource-autonomousdatabase AutonomousDatabase}"]

module CreateAutonomousDatabase : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_autonomous_database_input,
      create_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_input ->
    (create_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_input ->
    ( create_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new Autonomous Database."]

module CreateAutonomousDatabaseWallet : sig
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
    ( create_autonomous_database_wallet_input,
      create_autonomous_database_wallet_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_wallet_input ->
    (create_autonomous_database_wallet_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_autonomous_database_wallet_input ->
    ( create_autonomous_database_wallet_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new wallet for the specified Autonomous Database."]

module DeleteAutonomousDatabase : sig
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
    ( delete_autonomous_database_input,
      delete_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_autonomous_database_input ->
    (delete_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_autonomous_database_input ->
    ( delete_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the specified Autonomous Database."]

module FailoverAutonomousDatabase : sig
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
    ( failover_autonomous_database_input,
      failover_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    failover_autonomous_database_input ->
    (failover_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    failover_autonomous_database_input ->
    ( failover_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Initiates a failover of the specified Autonomous Database to a standby peer database."]

module GetAutonomousDatabase : sig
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
    ( get_autonomous_database_input,
      get_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_input ->
    (get_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_input ->
    ( get_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about a specific Autonomous Database."]

module GetAutonomousDatabaseWalletDetails : sig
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
    ( get_autonomous_database_wallet_details_input,
      get_autonomous_database_wallet_details_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_wallet_details_input ->
    (get_autonomous_database_wallet_details_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_autonomous_database_wallet_details_input ->
    ( get_autonomous_database_wallet_details_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets the wallet details for the specified Autonomous Database."]

module ListAutonomousDatabaseClones : sig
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
    ( list_autonomous_database_clones_input,
      list_autonomous_database_clones_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_clones_input ->
    (list_autonomous_database_clones_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_clones_input ->
    ( list_autonomous_database_clones_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_database_clones_input,
      list_autonomous_database_clones_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_clones_input ->
    (list_autonomous_database_clones_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_database_clones_output -> autonomous_database_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the clones of the specified Autonomous Database."]

module ListAutonomousDatabasePeers : sig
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
    ( list_autonomous_database_peers_input,
      list_autonomous_database_peers_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_peers_input ->
    (list_autonomous_database_peers_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_peers_input ->
    ( list_autonomous_database_peers_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_database_peers_input,
      list_autonomous_database_peers_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_database_peers_input ->
    (list_autonomous_database_peers_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_database_peers_output -> autonomous_database_peer_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists the peer databases of the specified Autonomous Database."]

module ListAutonomousDatabases : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_autonomous_databases_input,
      list_autonomous_databases_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_databases_input ->
    (list_autonomous_databases_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_databases_input ->
    ( list_autonomous_databases_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_databases_input,
      list_autonomous_databases_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_databases_input ->
    (list_autonomous_databases_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_databases_output -> autonomous_database_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the Autonomous Databases owned by your Amazon Web Services account in \
   the current Amazon Web Services Region."]

module RebootAutonomousDatabase : sig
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
    ( reboot_autonomous_database_input,
      reboot_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    reboot_autonomous_database_input ->
    (reboot_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    reboot_autonomous_database_input ->
    ( reboot_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Reboots the specified Autonomous Database."]

module RestoreAutonomousDatabase : sig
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
    ( restore_autonomous_database_input,
      restore_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    restore_autonomous_database_input ->
    (restore_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    restore_autonomous_database_input ->
    ( restore_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Restores the specified Autonomous Database to a point in time."]

module ShrinkAutonomousDatabase : sig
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
    ( shrink_autonomous_database_input,
      shrink_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    shrink_autonomous_database_input ->
    (shrink_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    shrink_autonomous_database_input ->
    ( shrink_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Shrinks the storage of the specified Autonomous Database to reclaim unused space."]

module StartAutonomousDatabase : sig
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
    ( start_autonomous_database_input,
      start_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_autonomous_database_input ->
    (start_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_autonomous_database_input ->
    ( start_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Starts the specified Autonomous Database."]

module StopAutonomousDatabase : sig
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
    ( stop_autonomous_database_input,
      stop_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    stop_autonomous_database_input ->
    (stop_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    stop_autonomous_database_input ->
    ( stop_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Stops the specified Autonomous Database."]

module SwitchoverAutonomousDatabase : sig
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
    ( switchover_autonomous_database_input,
      switchover_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    switchover_autonomous_database_input ->
    (switchover_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    switchover_autonomous_database_input ->
    ( switchover_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Performs a switchover of the specified Autonomous Database to a standby peer database."]

module UpdateAutonomousDatabase : sig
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
    ( update_autonomous_database_input,
      update_autonomous_database_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_autonomous_database_input ->
    (update_autonomous_database_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_autonomous_database_input ->
    ( update_autonomous_database_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates the properties of an Autonomous Database."]

[@@@ocaml.text "{2:resource-cloudautonomousvmcluster CloudAutonomousVmCluster}"]

module CreateCloudAutonomousVmCluster : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_cloud_autonomous_vm_cluster_input,
      create_cloud_autonomous_vm_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_autonomous_vm_cluster_input ->
    (create_cloud_autonomous_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_autonomous_vm_cluster_input ->
    ( create_cloud_autonomous_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new Autonomous VM cluster in the specified Exadata infrastructure."]

module DeleteCloudAutonomousVmCluster : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_cloud_autonomous_vm_cluster_input,
      delete_cloud_autonomous_vm_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_autonomous_vm_cluster_input ->
    (delete_cloud_autonomous_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_autonomous_vm_cluster_input ->
    ( delete_cloud_autonomous_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an Autonomous VM cluster."]

module GetCloudAutonomousVmCluster : sig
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
    ( get_cloud_autonomous_vm_cluster_input,
      get_cloud_autonomous_vm_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_autonomous_vm_cluster_input ->
    (get_cloud_autonomous_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_autonomous_vm_cluster_input ->
    ( get_cloud_autonomous_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about a specific Autonomous VM cluster."]

module ListAutonomousVirtualMachines : sig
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
    ( list_autonomous_virtual_machines_input,
      list_autonomous_virtual_machines_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_virtual_machines_input ->
    (list_autonomous_virtual_machines_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_virtual_machines_input ->
    ( list_autonomous_virtual_machines_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_autonomous_virtual_machines_input,
      list_autonomous_virtual_machines_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_autonomous_virtual_machines_input ->
    (list_autonomous_virtual_machines_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_autonomous_virtual_machines_output -> autonomous_virtual_machine_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all Autonomous VMs in an Autonomous VM cluster."]

module ListCloudAutonomousVmClusters : sig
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
    ( list_cloud_autonomous_vm_clusters_input,
      list_cloud_autonomous_vm_clusters_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_autonomous_vm_clusters_input ->
    (list_cloud_autonomous_vm_clusters_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_autonomous_vm_clusters_input ->
    ( list_cloud_autonomous_vm_clusters_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_cloud_autonomous_vm_clusters_input,
      list_cloud_autonomous_vm_clusters_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_autonomous_vm_clusters_input ->
    (list_cloud_autonomous_vm_clusters_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_cloud_autonomous_vm_clusters_output -> cloud_autonomous_vm_cluster_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all Autonomous VM clusters in a specified Cloud Exadata infrastructure."]

[@@@ocaml.text "{2:resource-cloudexadatainfrastructure CloudExadataInfrastructure}"]

module CreateCloudExadataInfrastructure : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_cloud_exadata_infrastructure_input,
      create_cloud_exadata_infrastructure_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_exadata_infrastructure_input ->
    (create_cloud_exadata_infrastructure_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_exadata_infrastructure_input ->
    ( create_cloud_exadata_infrastructure_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates an Exadata infrastructure."]

module DeleteCloudExadataInfrastructure : sig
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
    ( delete_cloud_exadata_infrastructure_input,
      delete_cloud_exadata_infrastructure_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_exadata_infrastructure_input ->
    (delete_cloud_exadata_infrastructure_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_exadata_infrastructure_input ->
    ( delete_cloud_exadata_infrastructure_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified Exadata infrastructure. Before you use this operation, make sure to \
   delete all of the VM clusters that are hosted on this Exadata infrastructure."]

module GetCloudExadataInfrastructure : sig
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
    ( get_cloud_exadata_infrastructure_input,
      get_cloud_exadata_infrastructure_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_exadata_infrastructure_input ->
    (get_cloud_exadata_infrastructure_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_exadata_infrastructure_input ->
    ( get_cloud_exadata_infrastructure_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns information about the specified Exadata infrastructure."]

module GetCloudExadataInfrastructureUnallocatedResources : sig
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
    ( get_cloud_exadata_infrastructure_unallocated_resources_input,
      get_cloud_exadata_infrastructure_unallocated_resources_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_exadata_infrastructure_unallocated_resources_input ->
    (get_cloud_exadata_infrastructure_unallocated_resources_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_exadata_infrastructure_unallocated_resources_input ->
    ( get_cloud_exadata_infrastructure_unallocated_resources_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about unallocated resources in a specified Cloud Exadata Infrastructure."]

module GetDbServer : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_db_server_input, get_db_server_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_db_server_input ->
    (get_db_server_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_db_server_input ->
    (get_db_server_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Returns information about the specified database server."]

module ListCloudExadataInfrastructures : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( list_cloud_exadata_infrastructures_input,
      list_cloud_exadata_infrastructures_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_exadata_infrastructures_input ->
    (list_cloud_exadata_infrastructures_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_exadata_infrastructures_input ->
    ( list_cloud_exadata_infrastructures_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_cloud_exadata_infrastructures_input,
      list_cloud_exadata_infrastructures_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_exadata_infrastructures_input ->
    (list_cloud_exadata_infrastructures_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_cloud_exadata_infrastructures_output -> cloud_exadata_infrastructure_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the Exadata infrastructures owned by your Amazon Web Services account."]

module ListDbServers : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_db_servers_input, list_db_servers_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_servers_input ->
    (list_db_servers_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_servers_input ->
    (list_db_servers_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_db_servers_input, list_db_servers_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_servers_input ->
    (list_db_servers_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_servers_output -> db_server_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the database servers that belong to the specified Exadata \
   infrastructure."]

module UpdateCloudExadataInfrastructure : sig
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
    ( update_cloud_exadata_infrastructure_input,
      update_cloud_exadata_infrastructure_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_cloud_exadata_infrastructure_input ->
    (update_cloud_exadata_infrastructure_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_cloud_exadata_infrastructure_input ->
    ( update_cloud_exadata_infrastructure_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates the properties of an Exadata infrastructure resource."]

[@@@ocaml.text "{2:resource-cloudvmcluster CloudVmCluster}"]

module CreateCloudVmCluster : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( create_cloud_vm_cluster_input,
      create_cloud_vm_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_vm_cluster_input ->
    (create_cloud_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_cloud_vm_cluster_input ->
    ( create_cloud_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a VM cluster on the specified Exadata infrastructure."]

module DeleteCloudVmCluster : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    ( delete_cloud_vm_cluster_input,
      delete_cloud_vm_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_vm_cluster_input ->
    (delete_cloud_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_cloud_vm_cluster_input ->
    ( delete_cloud_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the specified VM cluster."]

module GetCloudVmCluster : sig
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
    (get_cloud_vm_cluster_input, get_cloud_vm_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_vm_cluster_input ->
    (get_cloud_vm_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_cloud_vm_cluster_input ->
    ( get_cloud_vm_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns information about the specified VM cluster."]

module ListCloudVmClusters : sig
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
    (list_cloud_vm_clusters_input, list_cloud_vm_clusters_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_vm_clusters_input ->
    (list_cloud_vm_clusters_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_vm_clusters_input ->
    ( list_cloud_vm_clusters_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_cloud_vm_clusters_input, list_cloud_vm_clusters_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_cloud_vm_clusters_input ->
    (list_cloud_vm_clusters_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_cloud_vm_clusters_output -> cloud_vm_cluster_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the VM clusters owned by your Amazon Web Services account or only the \
   ones on the specified Exadata infrastructure."]

[@@@ocaml.text "{2:resource-dbnode DbNode}"]

module GetDbNode : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_db_node_input, get_db_node_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t -> get_db_node_input -> (get_db_node_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_db_node_input ->
    (get_db_node_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Returns information about the specified DB node."]

module ListDbNodes : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (list_db_nodes_input, list_db_nodes_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_nodes_input ->
    (list_db_nodes_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_nodes_input ->
    (list_db_nodes_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator : (list_db_nodes_input, list_db_nodes_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_nodes_input ->
    (list_db_nodes_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_nodes_output -> db_node_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Returns information about the DB nodes for the specified VM cluster."]

module RebootDbNode : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (reboot_db_node_input, reboot_db_node_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_node_input ->
    (reboot_db_node_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_node_input ->
    (reboot_db_node_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Reboots the specified DB node in a VM cluster."]

module StartDbNode : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (start_db_node_input, start_db_node_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_db_node_input ->
    (start_db_node_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_db_node_input ->
    (start_db_node_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Starts the specified DB node in a VM cluster."]

module StopDbNode : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (stop_db_node_input, stop_db_node_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    stop_db_node_input ->
    (stop_db_node_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    stop_db_node_input ->
    (stop_db_node_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Stops the specified DB node in a VM cluster."]

[@@@ocaml.text "{2:resource-odbnetwork OdbNetwork}"]

module CreateOdbNetwork : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (create_odb_network_input, create_odb_network_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_odb_network_input ->
    (create_odb_network_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_odb_network_input ->
    ( create_odb_network_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates an ODB network."]

module DeleteOdbNetwork : sig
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
    (delete_odb_network_input, delete_odb_network_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_odb_network_input ->
    (delete_odb_network_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_odb_network_input ->
    ( delete_odb_network_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the specified ODB network."]

module GetOdbNetwork : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_odb_network_input, get_odb_network_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_odb_network_input ->
    (get_odb_network_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_odb_network_input ->
    (get_odb_network_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Returns information about the specified ODB network."]

module ListOdbNetworks : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (list_odb_networks_input, list_odb_networks_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_odb_networks_input ->
    (list_odb_networks_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_odb_networks_input ->
    ( list_odb_networks_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_odb_networks_input, list_odb_networks_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_odb_networks_input ->
    (list_odb_networks_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_odb_networks_output -> odb_network_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Returns information about the ODB networks owned by your Amazon Web Services account."]

module UpdateOdbNetwork : sig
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
    (update_odb_network_input, update_odb_network_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_odb_network_input ->
    (update_odb_network_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_odb_network_input ->
    ( update_odb_network_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates properties of a specified ODB network."]

[@@@ocaml.text "{2:resource-odbpeeringconnection OdbPeeringConnection}"]

module CreateOdbPeeringConnection : sig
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
    ( create_odb_peering_connection_input,
      create_odb_peering_connection_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_odb_peering_connection_input ->
    (create_odb_peering_connection_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_odb_peering_connection_input ->
    ( create_odb_peering_connection_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a peering connection between an ODB network and a VPC.\n\n\
  \ A peering connection enables private connectivity between the networks for application-tier \
   communication."]

module DeleteOdbPeeringConnection : sig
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
    ( delete_odb_peering_connection_input,
      delete_odb_peering_connection_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_odb_peering_connection_input ->
    (delete_odb_peering_connection_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_odb_peering_connection_input ->
    ( delete_odb_peering_connection_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an ODB peering connection.\n\n\
  \ When you delete an ODB peering connection, the underlying VPC peering connection is also \
   deleted."]

module GetOdbPeeringConnection : sig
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
    ( get_odb_peering_connection_input,
      get_odb_peering_connection_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_odb_peering_connection_input ->
    (get_odb_peering_connection_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_odb_peering_connection_input ->
    ( get_odb_peering_connection_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves information about an ODB peering connection."]

module ListOdbPeeringConnections : sig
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
    ( list_odb_peering_connections_input,
      list_odb_peering_connections_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_odb_peering_connections_input ->
    (list_odb_peering_connections_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_odb_peering_connections_input ->
    ( list_odb_peering_connections_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_odb_peering_connections_input,
      list_odb_peering_connections_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_odb_peering_connections_input ->
    (list_odb_peering_connections_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_odb_peering_connections_output -> odb_peering_connection_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Lists all ODB peering connections or those associated with a specific ODB network."]

module UpdateOdbPeeringConnection : sig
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
    ( update_odb_peering_connection_input,
      update_odb_peering_connection_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_odb_peering_connection_input ->
    (update_odb_peering_connection_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_odb_peering_connection_input ->
    ( update_odb_peering_connection_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Modifies the settings of an Oracle Database\\@Amazon Web Services peering connection. You can \
   update the display name and add or remove CIDR blocks from the peering connection."]
