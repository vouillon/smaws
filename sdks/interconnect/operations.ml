open Types
open Service_metadata

module Errors = struct
  type t = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module AcceptConnectionProposal = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : accept_connection_proposal_request) -> [])
      ~input_serializer:(fun (request : accept_connection_proposal_request) ->
        Json_serializers.accept_connection_proposal_request_to_yojson request)
      ~shape_name:"Interconnect.AcceptConnectionProposal" ~service
      ~output_deserializer:Json_deserializers.accept_connection_proposal_response_of_yojson
      ~error_deserializer

  let request context (request : accept_connection_proposal_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_connection_proposal_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnectionProposal = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connection_proposal_request) -> [])
      ~input_serializer:(fun (request : describe_connection_proposal_request) ->
        Json_serializers.describe_connection_proposal_request_to_yojson request)
      ~shape_name:"Interconnect.DescribeConnectionProposal" ~service
      ~output_deserializer:Json_deserializers.describe_connection_proposal_response_of_yojson
      ~error_deserializer

  let request context (request : describe_connection_proposal_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connection_proposal_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnection = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_request) -> [])
      ~input_serializer:(fun (request : create_connection_request) ->
        Json_serializers.create_connection_request_to_yojson request)
      ~shape_name:"Interconnect.CreateConnection" ~service
      ~output_deserializer:Json_deserializers.create_connection_response_of_yojson
      ~error_deserializer

  let request context (request : create_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnection = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_connection_request) -> [])
      ~input_serializer:(fun (request : get_connection_request) ->
        Json_serializers.get_connection_request_to_yojson request)
      ~shape_name:"Interconnect.GetConnection" ~service
      ~output_deserializer:Json_deserializers.get_connection_response_of_yojson ~error_deserializer

  let request context (request : get_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_request) -> [])
      ~input_serializer:(fun (request : delete_connection_request) ->
        Json_serializers.delete_connection_request_to_yojson request)
      ~shape_name:"Interconnect.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnvironment = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_environment_request) -> [])
      ~input_serializer:(fun (request : get_environment_request) ->
        Json_serializers.get_environment_request_to_yojson request)
      ~shape_name:"Interconnect.GetEnvironment" ~service
      ~output_deserializer:Json_deserializers.get_environment_response_of_yojson ~error_deserializer

  let request context (request : get_environment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_environment_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAttachPoints = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_attach_points_request) -> [])
      ~input_serializer:(fun (request : list_attach_points_request) ->
        Json_serializers.list_attach_points_request_to_yojson request)
      ~shape_name:"Interconnect.ListAttachPoints" ~service
      ~output_deserializer:Json_deserializers.list_attach_points_response_of_yojson
      ~error_deserializer

  let request context (request : list_attach_points_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attach_points_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attach_points_request) (output : list_attach_points_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_attach_points_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attach_points_response) =
    match Some output.attach_points with Some items -> items | None -> []
end

module ListConnections = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connections_request) -> [])
      ~input_serializer:(fun (request : list_connections_request) ->
        Json_serializers.list_connections_request_to_yojson request)
      ~shape_name:"Interconnect.ListConnections" ~service
      ~output_deserializer:Json_deserializers.list_connections_response_of_yojson
      ~error_deserializer

  let request context (request : list_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connections_request) (output : list_connections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connections_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_connections_response) =
    match output.connections with Some items -> items | None -> []
end

module ListEnvironments = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_environments_request) -> [])
      ~input_serializer:(fun (request : list_environments_request) ->
        Json_serializers.list_environments_request_to_yojson request)
      ~shape_name:"Interconnect.ListEnvironments" ~service
      ~output_deserializer:Json_deserializers.list_environments_response_of_yojson
      ~error_deserializer

  let request context (request : list_environments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_environments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_environments_request) (output : list_environments_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_environments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_environments_response) =
    match Some output.environments with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"Interconnect.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"Interconnect.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Interconnect.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnection = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connection_request) -> [])
      ~input_serializer:(fun (request : update_connection_request) ->
        Json_serializers.update_connection_request_to_yojson request)
      ~shape_name:"Interconnect.UpdateConnection" ~service
      ~output_deserializer:Json_deserializers.update_connection_response_of_yojson
      ~error_deserializer

  let request context (request : update_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_connection_response (x : get_connection_response) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "connection"
          (fun v -> jmespath_of_connection v)
          x.connection;
      ]

  and jmespath_of_connection (x : connection) =
    Smaws_Lib.Waiter.Convert.object_
      [
        Smaws_Lib.Waiter.Convert.optional "tags" (fun v -> jmespath_of_tag_map v) x.tags;
        Smaws_Lib.Waiter.Convert.required "activationKey"
          (Smaws_Lib.Jmespath.String x.activation_key);
        Smaws_Lib.Waiter.Convert.required "ownerAccount" (Smaws_Lib.Jmespath.String x.owner_account);
        Smaws_Lib.Waiter.Convert.optional "billingTier"
          (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
          x.billing_tier;
        Smaws_Lib.Waiter.Convert.required "sharedId" (Smaws_Lib.Jmespath.String x.shared_id);
        Smaws_Lib.Waiter.Convert.required "state" (jmespath_of_connection_state x.state);
        Smaws_Lib.Waiter.Convert.required "type" (Smaws_Lib.Jmespath.String x.type_);
        Smaws_Lib.Waiter.Convert.required "location" (Smaws_Lib.Jmespath.String x.location);
        Smaws_Lib.Waiter.Convert.required "provider" (jmespath_of_provider x.provider);
        Smaws_Lib.Waiter.Convert.required "environmentId"
          (Smaws_Lib.Jmespath.String x.environment_id);
        Smaws_Lib.Waiter.Convert.required "attachPoint" (jmespath_of_attach_point x.attach_point);
        Smaws_Lib.Waiter.Convert.required "bandwidth" (Smaws_Lib.Jmespath.String x.bandwidth);
        Smaws_Lib.Waiter.Convert.required "description" (Smaws_Lib.Jmespath.String x.description);
        Smaws_Lib.Waiter.Convert.required "arn" (Smaws_Lib.Jmespath.String x.arn);
        Smaws_Lib.Waiter.Convert.required "id" (Smaws_Lib.Jmespath.String x.id);
      ]

  and jmespath_of_tag_map (x : tag_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_connection_state (x : connection_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATING -> "updating"
      | FAILED -> "failed"
      | DELETED -> "deleted"
      | DELETING -> "deleting"
      | DOWN -> "down"
      | PENDING -> "pending"
      | REQUESTED -> "requested"
      | AVAILABLE -> "available"
      | Unknown_value v -> v)

  and jmespath_of_provider (x : provider) =
    match x with
    | LastMileProvider v ->
        Smaws_Lib.Jmespath.Object [ ("lastMileProvider", Smaws_Lib.Jmespath.String v) ]
    | CloudServiceProvider v ->
        Smaws_Lib.Jmespath.Object [ ("cloudServiceProvider", Smaws_Lib.Jmespath.String v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  and jmespath_of_attach_point (x : attach_point) =
    match x with
    | Arn v -> Smaws_Lib.Jmespath.Object [ ("arn", Smaws_Lib.Jmespath.String v) ]
    | DirectConnectGateway v ->
        Smaws_Lib.Jmespath.Object [ ("directConnectGateway", Smaws_Lib.Jmespath.String v) ]
    | Unknown_value _ -> Smaws_Lib.Jmespath.Object []

  let connection_available =
    {
      Smaws_Lib.Waiter.name = "ConnectionAvailable";
      operation = GetConnection.operation;
      to_jmespath = jmespath_of_get_connection_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "connection.state";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "connection.state";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "connection.state";
                  expected = "down";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_connection_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait connection_available input

  let connection_deleted =
    {
      Smaws_Lib.Waiter.name = "ConnectionDeleted";
      operation = GetConnection.operation;
      to_jmespath = jmespath_of_get_connection_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "connection.state";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_connection_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait connection_deleted input
end
