open Smaws_Lib.Json.SerializeHelpers
open Types

let savings_estimation_mode_to_yojson (x : savings_estimation_mode) =
  match x with
  | AFTER_DISCOUNTS -> `String "AfterDiscounts"
  | BEFORE_DISCOUNTS -> `String "BeforeDiscounts"
  | Unknown_value v -> `String v

let member_account_discount_visibility_to_yojson (x : member_account_discount_visibility) =
  match x with NONE -> `String "None" | ALL -> `String "All" | Unknown_value v -> `String v

let term_to_yojson (x : term) =
  match x with
  | THREE_YEARS -> `String "ThreeYears"
  | ONE_YEAR -> `String "OneYear"
  | Unknown_value v -> `String v

let payment_option_to_yojson (x : payment_option) =
  match x with
  | NO_UPFRONT -> `String "NoUpfront"
  | PARTIAL_UPFRONT -> `String "PartialUpfront"
  | ALL_UPFRONT -> `String "AllUpfront"
  | Unknown_value v -> `String v

let preferred_commitment_to_yojson (x : preferred_commitment) =
  assoc_to_yojson
    [
      ("paymentOption", option_to_yojson payment_option_to_yojson x.payment_option);
      ("term", option_to_yojson term_to_yojson x.term);
    ]

let update_preferences_request_to_yojson (x : update_preferences_request) =
  assoc_to_yojson
    [
      ("preferredCommitment", option_to_yojson preferred_commitment_to_yojson x.preferred_commitment);
      ( "memberAccountDiscountVisibility",
        option_to_yojson member_account_discount_visibility_to_yojson
          x.member_account_discount_visibility );
      ( "savingsEstimationMode",
        option_to_yojson savings_estimation_mode_to_yojson x.savings_estimation_mode );
    ]

let enrollment_status_to_yojson (x : enrollment_status) =
  match x with
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let update_enrollment_status_request_to_yojson (x : update_enrollment_status_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.include_member_accounts );
      ("status", Some (enrollment_status_to_yojson x.status));
    ]

let time_period_to_yojson (x : time_period) =
  assoc_to_yojson
    [
      ("end", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.end_));
      ("start", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.start));
    ]

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.value);
      ("key", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let summary_metrics_to_yojson (x : summary_metrics) =
  match x with SAVINGS_PERCENTAGE -> `String "SavingsPercentage" | Unknown_value v -> `String v

let summary_metrics_list_to_yojson tree = list_to_yojson summary_metrics_to_yojson tree

let resource_type_to_yojson (x : resource_type) =
  match x with
  | SAGE_MAKER_ENDPOINT -> `String "SageMakerEndpoint"
  | WORK_SPACES -> `String "WorkSpaces"
  | DOCUMENT_DB_CLUSTER -> `String "DocumentDBCluster"
  | MEMORY_DB_CLUSTER -> `String "MemoryDBCluster"
  | ELASTI_CACHE_CLUSTER -> `String "ElastiCacheCluster"
  | DYNAMO_DB_TABLE -> `String "DynamoDBTable"
  | NAT_GATEWAY -> `String "NatGateway"
  | MEMORY_DB_RESERVED_INSTANCES -> `String "MemoryDbReservedInstances"
  | DYNAMO_DB_RESERVED_CAPACITY -> `String "DynamoDbReservedCapacity"
  | AURORA_DB_CLUSTER_STORAGE -> `String "AuroraDbClusterStorage"
  | RDS_DB_INSTANCE -> `String "RdsDbInstance"
  | RDS_DB_INSTANCE_STORAGE -> `String "RdsDbInstanceStorage"
  | ELASTI_CACHE_RESERVED_INSTANCES -> `String "ElastiCacheReservedInstances"
  | REDSHIFT_RESERVED_INSTANCES -> `String "RedshiftReservedInstances"
  | OPEN_SEARCH_RESERVED_INSTANCES -> `String "OpenSearchReservedInstances"
  | RDS_RESERVED_INSTANCES -> `String "RdsReservedInstances"
  | EC2_RESERVED_INSTANCES -> `String "Ec2ReservedInstances"
  | SAGE_MAKER_SAVINGS_PLANS -> `String "SageMakerSavingsPlans"
  | COMPUTE_SAVINGS_PLANS -> `String "ComputeSavingsPlans"
  | EC2_INSTANCE_SAVINGS_PLANS -> `String "Ec2InstanceSavingsPlans"
  | EC2_AUTO_SCALING_GROUP -> `String "Ec2AutoScalingGroup"
  | ECS_SERVICE -> `String "EcsService"
  | EBS_VOLUME -> `String "EbsVolume"
  | LAMBDA_FUNCTION -> `String "LambdaFunction"
  | EC2_INSTANCE -> `String "Ec2Instance"
  | Unknown_value v -> `String v

let resource_type_list_to_yojson tree = list_to_yojson resource_type_to_yojson tree

let resource_id_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let resource_arn_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let region_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let recommendation_id_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let order_to_yojson (x : order) =
  match x with DESC -> `String "Desc" | ASC -> `String "Asc" | Unknown_value v -> `String v

let order_by_to_yojson (x : order_by) =
  assoc_to_yojson
    [
      ("order", option_to_yojson order_to_yojson x.order);
      ( "dimension",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.dimension );
    ]

let max_results_to_yojson = int_to_yojson

let implementation_effort_to_yojson (x : implementation_effort) =
  match x with
  | VERY_HIGH -> `String "VeryHigh"
  | HIGH -> `String "High"
  | MEDIUM -> `String "Medium"
  | LOW -> `String "Low"
  | VERY_LOW -> `String "VeryLow"
  | Unknown_value v -> `String v

let implementation_effort_list_to_yojson tree = list_to_yojson implementation_effort_to_yojson tree
let account_id_to_yojson = string_to_yojson
let account_id_list_to_yojson tree = list_to_yojson account_id_to_yojson tree

let action_type_to_yojson (x : action_type) =
  match x with
  | SCALE_IN -> `String "ScaleIn"
  | DELETE -> `String "Delete"
  | MIGRATE_TO_GRAVITON -> `String "MigrateToGraviton"
  | PURCHASE_RESERVED_INSTANCES -> `String "PurchaseReservedInstances"
  | PURCHASE_SAVINGS_PLANS -> `String "PurchaseSavingsPlans"
  | UPGRADE -> `String "Upgrade"
  | STOP -> `String "Stop"
  | RIGHTSIZE -> `String "Rightsize"
  | Unknown_value v -> `String v

let action_type_list_to_yojson tree = list_to_yojson action_type_to_yojson tree

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("recommendationIds", option_to_yojson recommendation_id_list_to_yojson x.recommendation_ids);
      ("resourceArns", option_to_yojson resource_arn_list_to_yojson x.resource_arns);
      ("resourceIds", option_to_yojson resource_id_list_to_yojson x.resource_ids);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("actionTypes", option_to_yojson action_type_list_to_yojson x.action_types);
      ("resourceTypes", option_to_yojson resource_type_list_to_yojson x.resource_types);
      ("regions", option_to_yojson region_list_to_yojson x.regions);
      ("accountIds", option_to_yojson account_id_list_to_yojson x.account_ids);
      ( "implementationEfforts",
        option_to_yojson implementation_effort_list_to_yojson x.implementation_efforts );
      ( "rollbackPossible",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.rollback_possible );
      ( "restartNeeded",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.restart_needed
      );
    ]

let list_recommendations_request_to_yojson (x : list_recommendations_request) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "includeAllRecommendations",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.primitive_boolean_to_yojson
          x.include_all_recommendations );
      ("orderBy", option_to_yojson order_by_to_yojson x.order_by);
      ("filter", option_to_yojson filter_to_yojson x.filter);
    ]

let list_recommendation_summaries_request_to_yojson (x : list_recommendation_summaries_request) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("metrics", option_to_yojson summary_metrics_list_to_yojson x.metrics);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("groupBy", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.group_by));
      ("filter", option_to_yojson filter_to_yojson x.filter);
    ]

let list_enrollment_statuses_request_to_yojson (x : list_enrollment_statuses_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("accountId", option_to_yojson account_id_to_yojson x.account_id);
      ( "includeOrganizationInfo",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.primitive_boolean_to_yojson
          x.include_organization_info );
    ]

let granularity_type_to_yojson (x : granularity_type) =
  match x with
  | MONTHLY -> `String "Monthly"
  | DAILY -> `String "Daily"
  | Unknown_value v -> `String v

let list_efficiency_metrics_request_to_yojson (x : list_efficiency_metrics_request) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("orderBy", option_to_yojson order_by_to_yojson x.order_by);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("timePeriod", Some (time_period_to_yojson x.time_period));
      ("granularity", Some (granularity_type_to_yojson x.granularity));
      ( "groupBy",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.group_by );
    ]

let get_recommendation_request_to_yojson (x : get_recommendation_request) =
  assoc_to_yojson
    [
      ( "recommendationId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.recommendation_id) );
    ]

let get_preferences_request_to_yojson = unit_to_yojson
