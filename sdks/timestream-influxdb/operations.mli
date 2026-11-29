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
[@@ocaml.doc "A list of tags applied to the resource."]

module TagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (tag_resource_request, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Tags are composed of a Key/Value pairs. You can use tags to categorize and track your \
   Timestream for InfluxDB resources."]

module UntagResource : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation :
    (untag_resource_request, Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes the tag from the specified resource."]

[@@@ocaml.text "{2:resource-dbcluster DbCluster}"]

module CreateDbCluster : sig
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
    (create_db_cluster_input, create_db_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_db_cluster_input ->
    (create_db_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_db_cluster_input ->
    ( create_db_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new Timestream for InfluxDB cluster."]

module DeleteDbCluster : sig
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
    (delete_db_cluster_input, delete_db_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_db_cluster_input ->
    (delete_db_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_db_cluster_input ->
    ( delete_db_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a Timestream for InfluxDB cluster."]

module GetDbCluster : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_db_cluster_input, get_db_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_db_cluster_input ->
    (get_db_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_db_cluster_input ->
    (get_db_cluster_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Retrieves information about a Timestream for InfluxDB cluster."]

module ListDbClusters : sig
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
    (list_db_clusters_input, list_db_clusters_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_clusters_input ->
    (list_db_clusters_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_clusters_input ->
    (list_db_clusters_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result

  val paginator :
    (list_db_clusters_input, list_db_clusters_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_clusters_input ->
    (list_db_clusters_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_clusters_output -> db_cluster_summary_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Returns a list of Timestream for InfluxDB DB clusters."]

module ListDbInstancesForCluster : sig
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
    ( list_db_instances_for_cluster_input,
      list_db_instances_for_cluster_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_for_cluster_input ->
    (list_db_instances_for_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_for_cluster_input ->
    ( list_db_instances_for_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_db_instances_for_cluster_input,
      list_db_instances_for_cluster_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_for_cluster_input ->
    (list_db_instances_for_cluster_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_instances_for_cluster_output -> db_instance_for_cluster_summary_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Returns a list of Timestream for InfluxDB clusters."]

module RebootDbCluster : sig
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
    (reboot_db_cluster_input, reboot_db_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_cluster_input ->
    (reboot_db_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_cluster_input ->
    ( reboot_db_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Reboots a Timestream for InfluxDB cluster."]

module UpdateDbCluster : sig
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
    (update_db_cluster_input, update_db_cluster_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_db_cluster_input ->
    (update_db_cluster_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_db_cluster_input ->
    ( update_db_cluster_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates a Timestream for InfluxDB cluster."]

[@@@ocaml.text "{2:resource-dbinstance DbInstance}"]

module CreateDbInstance : sig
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
    (create_db_instance_input, create_db_instance_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_db_instance_input ->
    (create_db_instance_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_db_instance_input ->
    ( create_db_instance_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a new Timestream for InfluxDB DB instance."]

module DeleteDbInstance : sig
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
    (delete_db_instance_input, delete_db_instance_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_db_instance_input ->
    (delete_db_instance_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_db_instance_input ->
    ( delete_db_instance_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a Timestream for InfluxDB DB instance."]

module GetDbInstance : sig
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]
  [@@ocaml.doc " The protocol's errors and those the operation declares "]

  val error_to_string : errors -> string

  val operation : (get_db_instance_input, get_db_instance_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_db_instance_input ->
    (get_db_instance_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_db_instance_input ->
    (get_db_instance_output Smaws_Lib.Response.t, [> errors ] * Smaws_Lib.Response.metadata) result
end
[@@ocaml.doc "Returns a Timestream for InfluxDB DB instance."]

module ListDbInstances : sig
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
    (list_db_instances_input, list_db_instances_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_input ->
    (list_db_instances_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_input ->
    ( list_db_instances_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    (list_db_instances_input, list_db_instances_output, [> errors ]) Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_instances_input ->
    (list_db_instances_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_instances_output -> db_instance_summary_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Returns a list of Timestream for InfluxDB DB instances."]

module RebootDbInstance : sig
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
    (reboot_db_instance_input, reboot_db_instance_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_instance_input ->
    (reboot_db_instance_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    reboot_db_instance_input ->
    ( reboot_db_instance_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Reboots a Timestream for InfluxDB instance."]

module UpdateDbInstance : sig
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
    (update_db_instance_input, update_db_instance_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_db_instance_input ->
    (update_db_instance_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_db_instance_input ->
    ( update_db_instance_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates a Timestream for InfluxDB DB instance."]

[@@@ocaml.text "{2:resource-dbparametergroup DbParameterGroup}"]

module CreateDbParameterGroup : sig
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
    ( create_db_parameter_group_input,
      create_db_parameter_group_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_db_parameter_group_input ->
    (create_db_parameter_group_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_db_parameter_group_input ->
    ( create_db_parameter_group_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new Timestream for InfluxDB DB parameter group to associate with DB instances."]

module GetDbParameterGroup : sig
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
    (get_db_parameter_group_input, get_db_parameter_group_output, [> errors ]) Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_db_parameter_group_input ->
    (get_db_parameter_group_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_db_parameter_group_input ->
    ( get_db_parameter_group_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a Timestream for InfluxDB DB parameter group."]

module ListDbParameterGroups : sig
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
    ( list_db_parameter_groups_input,
      list_db_parameter_groups_output,
      [> errors ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_db_parameter_groups_input ->
    (list_db_parameter_groups_output, [> errors ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_db_parameter_groups_input ->
    ( list_db_parameter_groups_output Smaws_Lib.Response.t,
      [> errors ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_db_parameter_groups_input,
      list_db_parameter_groups_output,
      [> errors ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_db_parameter_groups_input ->
    (list_db_parameter_groups_output, [> errors ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_db_parameter_groups_output -> db_parameter_group_summary_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc "Returns a list of Timestream for InfluxDB DB parameter groups."]
