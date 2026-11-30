open Smaws_Lib.Json.SerializeHelpers
open Types

let workgroup_name_string_to_yojson = string_to_yojson
let string__to_yojson = string_to_yojson
let uui_d_to_yojson = string_to_yojson
let statement_string_to_yojson = string_to_yojson

let status_string_to_yojson (x : status_string) =
  match x with
  | SUBMITTED -> `String "SUBMITTED"
  | PICKED -> `String "PICKED"
  | STARTED -> `String "STARTED"
  | FINISHED -> `String "FINISHED"
  | ABORTED -> `String "ABORTED"
  | FAILED -> `String "FAILED"
  | ALL -> `String "ALL"
  | Unknown_value v -> `String v

let statement_name_string_to_yojson = string_to_yojson
let secret_arn_to_yojson = string_to_yojson
let parameter_name_to_yojson = string_to_yojson
let parameter_value_to_yojson = string_to_yojson

let sql_parameter_to_yojson (x : sql_parameter) =
  assoc_to_yojson
    [
      ("value", Some (parameter_value_to_yojson x.value));
      ("name", Some (parameter_name_to_yojson x.name));
    ]

let sql_parameters_list_to_yojson tree = list_to_yojson sql_parameter_to_yojson tree

let result_format_string_to_yojson (x : result_format_string) =
  match x with JSON -> `String "JSON" | CSV -> `String "CSV" | Unknown_value v -> `String v

let sql_list_to_yojson tree = list_to_yojson statement_string_to_yojson tree
let session_alive_seconds_to_yojson = int_to_yojson
let cluster_identifier_string_to_yojson = string_to_yojson
let page_size_to_yojson = int_to_yojson

let list_tables_request_to_yojson (x : list_tables_request) =
  assoc_to_yojson
    [
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("TablePattern", option_to_yojson string__to_yojson x.table_pattern);
      ("SchemaPattern", option_to_yojson string__to_yojson x.schema_pattern);
      ("ConnectedDatabase", option_to_yojson string__to_yojson x.connected_database);
      ("Database", Some (string__to_yojson x.database));
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
    ]

let list_statements_limit_to_yojson = int_to_yojson

let list_statements_request_to_yojson (x : list_statements_request) =
  assoc_to_yojson
    [
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
      ("Database", option_to_yojson string__to_yojson x.database);
      ( "RoleLevel",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.role_level );
      ("Status", option_to_yojson status_string_to_yojson x.status);
      ("StatementName", option_to_yojson statement_name_string_to_yojson x.statement_name);
      ("MaxResults", option_to_yojson list_statements_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let list_schemas_request_to_yojson (x : list_schemas_request) =
  assoc_to_yojson
    [
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("SchemaPattern", option_to_yojson string__to_yojson x.schema_pattern);
      ("ConnectedDatabase", option_to_yojson string__to_yojson x.connected_database);
      ("Database", Some (string__to_yojson x.database));
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
    ]

let list_databases_request_to_yojson (x : list_databases_request) =
  assoc_to_yojson
    [
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ("Database", Some (string__to_yojson x.database));
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
    ]

let get_statement_result_v2_request_to_yojson (x : get_statement_result_v2_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Id", Some (uui_d_to_yojson x.id));
    ]

let get_statement_result_request_to_yojson (x : get_statement_result_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Id", Some (uui_d_to_yojson x.id));
    ]

let client_token_to_yojson = string_to_yojson

let execute_statement_input_to_yojson (x : execute_statement_input) =
  assoc_to_yojson
    [
      ("SessionId", option_to_yojson uui_d_to_yojson x.session_id);
      ( "SessionKeepAliveSeconds",
        option_to_yojson session_alive_seconds_to_yojson x.session_keep_alive_seconds );
      ("ResultFormat", option_to_yojson result_format_string_to_yojson x.result_format);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("Parameters", option_to_yojson sql_parameters_list_to_yojson x.parameters);
      ("StatementName", option_to_yojson statement_name_string_to_yojson x.statement_name);
      ( "WithEvent",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.with_event );
      ("Database", option_to_yojson string__to_yojson x.database);
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
      ("Sql", Some (statement_string_to_yojson x.sql));
    ]

let describe_table_request_to_yojson (x : describe_table_request) =
  assoc_to_yojson
    [
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Table", option_to_yojson string__to_yojson x.table);
      ("Schema", option_to_yojson string__to_yojson x.schema);
      ("ConnectedDatabase", option_to_yojson string__to_yojson x.connected_database);
      ("Database", Some (string__to_yojson x.database));
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
    ]

let describe_statement_request_to_yojson (x : describe_statement_request) =
  assoc_to_yojson [ ("Id", Some (uui_d_to_yojson x.id)) ]

let cancel_statement_request_to_yojson (x : cancel_statement_request) =
  assoc_to_yojson [ ("Id", Some (uui_d_to_yojson x.id)) ]

let batch_execute_statement_input_to_yojson (x : batch_execute_statement_input) =
  assoc_to_yojson
    [
      ("SessionId", option_to_yojson uui_d_to_yojson x.session_id);
      ( "SessionKeepAliveSeconds",
        option_to_yojson session_alive_seconds_to_yojson x.session_keep_alive_seconds );
      ("ResultFormat", option_to_yojson result_format_string_to_yojson x.result_format);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("WorkgroupName", option_to_yojson workgroup_name_string_to_yojson x.workgroup_name);
      ("Parameters", option_to_yojson sql_parameters_list_to_yojson x.parameters);
      ("StatementName", option_to_yojson statement_name_string_to_yojson x.statement_name);
      ( "WithEvent",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.with_event );
      ("Database", option_to_yojson string__to_yojson x.database);
      ("DbUser", option_to_yojson string__to_yojson x.db_user);
      ("SecretArn", option_to_yojson secret_arn_to_yojson x.secret_arn);
      ( "ClusterIdentifier",
        option_to_yojson cluster_identifier_string_to_yojson x.cluster_identifier );
      ("Sqls", Some (sql_list_to_yojson x.sqls));
    ]
