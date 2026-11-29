open Types

module AcceptConnectionProposal : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( accept_connection_proposal_request,
      accept_connection_proposal_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    accept_connection_proposal_request ->
    (accept_connection_proposal_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    accept_connection_proposal_request ->
    ( accept_connection_proposal_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Accepts a connection proposal which was generated at a supported partner's portal.\n\n\
  \ The proposal contains the Environment and bandwidth that were chosen on the partner's portal \
   and cannot be modified.\n\n\
  \ Upon accepting the proposal a connection will be made between the AWS network as accessed via \
   the selected Attach Point and the network previously selected network on the partner's portal."]

module DescribeConnectionProposal : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( describe_connection_proposal_request,
      describe_connection_proposal_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_connection_proposal_request ->
    (describe_connection_proposal_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_connection_proposal_request ->
    ( describe_connection_proposal_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the details of a connection proposal generated at a partner's portal."]

module ListAttachPoints : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( list_attach_points_request,
      list_attach_points_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_attach_points_request ->
    (list_attach_points_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_attach_points_request ->
    ( list_attach_points_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_attach_points_request,
      list_attach_points_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_attach_points_request ->
    (list_attach_points_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_attach_points_response -> attach_point_descriptor_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Lists all Attach Points the caller has access to that are valid for the specified \
   {!Types.type-environment}."]

module ListTagsForResource : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( list_tags_for_resource_request,
      list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    (list_tags_for_resource_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "List all current tags on the specified resource. Currently this supports \
   {!Types.type-connection} resources."]

module TagResource : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( tag_resource_request,
      tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    (tag_resource_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Add new tags to the specified resource."]

module UntagResource : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( untag_resource_request,
      untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    (untag_resource_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes tags from the specified resource."]

[@@@ocaml.text "{2:resource-connection Connection}"]

module CreateConnection : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( create_connection_request,
      create_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_connection_request ->
    (create_connection_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_connection_request ->
    ( create_connection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Initiates the process to create a Connection across the specified Environment. \n\n\
  \ The Environment dictates the specified partner and location to which the other end of the \
   connection should attach. You can see a list of the available Environments by calling \
   {!module-ListEnvironments} \n\n\
  \ The Attach Point specifies where within the AWS Network your connection will logically \
   connect.\n\n\
  \ After a successful call to this method, the resulting {!Types.type-connection} will return an \
   Activation Key which will need to be brought to the specific partner's portal to confirm the \
   {!Types.type-connection} on both sides. (See [Environment$activationPageUrl] for a direct link \
   to the partner portal)."]

module DeleteConnection : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( delete_connection_request,
      delete_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_connection_request ->
    (delete_connection_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_connection_request ->
    ( delete_connection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an existing Connection with the supplied identifier.\n\n\
  \ This operation will also inform the remote partner of your intention to delete your \
   connection. Note, the partner may still require you to delete to fully clean up resources, but \
   the network connectivity provided by the {!Types.type-connection} will cease to exist."]

module GetConnection : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( get_connection_request,
      get_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_connection_request ->
    (get_connection_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_connection_request ->
    ( get_connection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes the current state of a Connection resource as specified by the identifier."]

module ListConnections : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( list_connections_request,
      list_connections_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_connections_request ->
    (list_connections_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_connections_request ->
    ( list_connections_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_connections_request,
      list_connections_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_connections_request ->
    (list_connections_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_connections_response -> connection_summaries_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Lists all connection objects to which the caller has access.\n\n\
  \ Allows for optional filtering by the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-list_connections_request.state}} {- \
   {!Types.type-list_connections_request.environment_id}} {- \
   {!Types.type-list_connections_request.provider}} {- [attach point]}}\n\
  \ Only {!Types.type-connection} objects matching all filters will be returned."]

module UpdateConnection : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( update_connection_request,
      update_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_connection_request ->
    (update_connection_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_connection_request ->
    ( update_connection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Modifies an existing connection. Currently we support modifications to the connection's \
   description and/or bandwidth."]

[@@@ocaml.text "{2:resource-environment Environment}"]

module GetEnvironment : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( get_environment_request,
      get_environment_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_environment_request ->
    (get_environment_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_environment_request ->
    ( get_environment_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes a specific {!Types.type-environment}"]

module ListEnvironments : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val operation :
    ( list_environments_request,
      list_environments_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Operation.t
  [@@ocaml.doc " The operation as data, runnable by any [Smaws_Lib.Runner] backend "]

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_environments_request ->
    (list_environments_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_environments_request ->
    ( list_environments_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result

  val paginator :
    ( list_environments_request,
      list_environments_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Paginator.t
  [@@ocaml.doc
    " The operation's pages, for any backend's [pages] function (see [Smaws_Lib.Paginator]) "]

  val pages :
    'http_type Smaws_Lib.Context.t ->
    list_environments_request ->
    (list_environments_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result Seq.t
  [@@ocaml.doc
    " The pages from [input] on, fetched as the sequence is read; a failed page is the last\n\
    \        element "]

  val items : list_environments_response -> environment_list
  [@@ocaml.doc " The items of a page ([[]] when it has none) "]
end
[@@ocaml.doc
  "Lists all of the environments that can produce connections that will land in the called AWS \
   region."]

module Waiters : sig
  val connection_available :
    ( get_connection_request,
      get_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Waiter.t

  val wait_until_connection_available :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    get_connection_request ->
    ( ( get_connection_response Smaws_Lib.Response.t,
        ([> Smaws_Lib.Protocols.AwsJson.error ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (get_connection_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [ConnectionAvailable] waiter: polls {!module-GetConnection}, waiting between 30 s and 120 \
     s in between."]

  val connection_deleted :
    ( get_connection_request,
      get_connection_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    Smaws_Lib.Waiter.t

  val wait_until_connection_deleted :
    'http_type Smaws_Lib.Context.t ->
    max_wait:float ->
    get_connection_request ->
    ( ( get_connection_response Smaws_Lib.Response.t,
        ([> Smaws_Lib.Protocols.AwsJson.error ] as 'error) * Smaws_Lib.Response.metadata )
      result,
      (get_connection_response, 'error) Smaws_Lib.Waiter.failure )
    result
  [@@ocaml.doc
    "The [ConnectionDeleted] waiter: polls {!module-GetConnection}, waiting between 30 s and 120 s \
     in between."]
end
[@@ocaml.doc
  "Waiters: poll an operation until a resource reaches a state (see [Smaws_Lib.Waiter]). \
   [max_wait] is in seconds."]
