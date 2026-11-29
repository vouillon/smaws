open Smaws_Lib.Json.SerializeHelpers
open Types

let zoned_date_time_to_yojson = string_to_yojson
let year_month_day_to_yojson = string_to_yojson
let value_to_yojson = string_to_yojson
let values_to_yojson tree = list_to_yojson value_to_yojson tree

let date_interval_to_yojson (x : date_interval) =
  assoc_to_yojson
    [
      ("End", Some (year_month_day_to_yojson x.end_));
      ("Start", Some (year_month_day_to_yojson x.start));
    ]

let generic_string_to_yojson = string_to_yojson
let usage_services_to_yojson tree = list_to_yojson generic_string_to_yojson tree
let arn_to_yojson = string_to_yojson

let cost_category_rule_version_to_yojson (x : cost_category_rule_version) =
  match x with
  | CostCategoryExpressionV1 -> `String "CostCategoryExpression.v1"
  | Unknown_value v -> `String v

let cost_category_value_to_yojson = string_to_yojson

let dimension_to_yojson (x : dimension) =
  match x with
  | ANOMALY_TOTAL_IMPACT_PERCENTAGE -> `String "ANOMALY_TOTAL_IMPACT_PERCENTAGE"
  | ANOMALY_TOTAL_IMPACT_ABSOLUTE -> `String "ANOMALY_TOTAL_IMPACT_ABSOLUTE"
  | INVOICING_ENTITY -> `String "INVOICING_ENTITY"
  | AGREEMENT_END_DATE_TIME_BEFORE -> `String "AGREEMENT_END_DATE_TIME_BEFORE"
  | AGREEMENT_END_DATE_TIME_AFTER -> `String "AGREEMENT_END_DATE_TIME_AFTER"
  | PAYMENT_OPTION -> `String "PAYMENT_OPTION"
  | SAVINGS_PLAN_ARN -> `String "SAVINGS_PLAN_ARN"
  | SAVINGS_PLANS_TYPE -> `String "SAVINGS_PLANS_TYPE"
  | RIGHTSIZING_TYPE -> `String "RIGHTSIZING_TYPE"
  | RESOURCE_ID -> `String "RESOURCE_ID"
  | RESERVATION_ID -> `String "RESERVATION_ID"
  | BILLING_ENTITY -> `String "BILLING_ENTITY"
  | INSTANCE_TYPE_FAMILY -> `String "INSTANCE_TYPE_FAMILY"
  | CACHE_ENGINE -> `String "CACHE_ENGINE"
  | DATABASE_ENGINE -> `String "DATABASE_ENGINE"
  | DEPLOYMENT_OPTION -> `String "DEPLOYMENT_OPTION"
  | LEGAL_ENTITY_NAME -> `String "LEGAL_ENTITY_NAME"
  | SUBSCRIPTION_ID -> `String "SUBSCRIPTION_ID"
  | PLATFORM -> `String "PLATFORM"
  | SCOPE -> `String "SCOPE"
  | TENANCY -> `String "TENANCY"
  | OPERATING_SYSTEM -> `String "OPERATING_SYSTEM"
  | RECORD_TYPE -> `String "RECORD_TYPE"
  | USAGE_TYPE_GROUP -> `String "USAGE_TYPE_GROUP"
  | USAGE_TYPE -> `String "USAGE_TYPE"
  | SERVICE_CODE -> `String "SERVICE_CODE"
  | SERVICE -> `String "SERVICE"
  | REGION -> `String "REGION"
  | PURCHASE_TYPE -> `String "PURCHASE_TYPE"
  | OPERATION -> `String "OPERATION"
  | LINKED_ACCOUNT_NAME -> `String "LINKED_ACCOUNT_NAME"
  | PAYER_ACCOUNT -> `String "PAYER_ACCOUNT"
  | LINKED_ACCOUNT -> `String "LINKED_ACCOUNT"
  | INSTANCE_TYPE -> `String "INSTANCE_TYPE"
  | AZ -> `String "AZ"
  | Unknown_value v -> `String v

let match_option_to_yojson (x : match_option) =
  match x with
  | GREATER_THAN_OR_EQUAL -> `String "GREATER_THAN_OR_EQUAL"
  | CASE_INSENSITIVE -> `String "CASE_INSENSITIVE"
  | CASE_SENSITIVE -> `String "CASE_SENSITIVE"
  | CONTAINS -> `String "CONTAINS"
  | ENDS_WITH -> `String "ENDS_WITH"
  | STARTS_WITH -> `String "STARTS_WITH"
  | ABSENT -> `String "ABSENT"
  | EQUALS -> `String "EQUALS"
  | Unknown_value v -> `String v

let match_options_to_yojson tree = list_to_yojson match_option_to_yojson tree

let dimension_values_to_yojson (x : dimension_values) =
  assoc_to_yojson
    [
      ("MatchOptions", option_to_yojson match_options_to_yojson x.match_options);
      ("Values", option_to_yojson values_to_yojson x.values);
      ("Key", option_to_yojson dimension_to_yojson x.key);
    ]

let tag_key_to_yojson = string_to_yojson

let tag_values_to_yojson (x : tag_values) =
  assoc_to_yojson
    [
      ("MatchOptions", option_to_yojson match_options_to_yojson x.match_options);
      ("Values", option_to_yojson values_to_yojson x.values);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let cost_category_name_to_yojson = string_to_yojson

let cost_category_values_to_yojson (x : cost_category_values) =
  assoc_to_yojson
    [
      ("MatchOptions", option_to_yojson match_options_to_yojson x.match_options);
      ("Values", option_to_yojson values_to_yojson x.values);
      ("Key", option_to_yojson cost_category_name_to_yojson x.key);
    ]

let rec expression_to_yojson (x : expression) =
  assoc_to_yojson
    [
      ("CostCategories", option_to_yojson cost_category_values_to_yojson x.cost_categories);
      ("Tags", option_to_yojson tag_values_to_yojson x.tags);
      ("Dimensions", option_to_yojson dimension_values_to_yojson x.dimensions);
      ("Not", option_to_yojson expression_to_yojson x.not);
      ("And", option_to_yojson expressions_to_yojson x.and_);
      ("Or", option_to_yojson expressions_to_yojson x.\#or);
    ]

and expressions_to_yojson tree = list_to_yojson expression_to_yojson tree

let cost_category_inherited_value_dimension_name_to_yojson
    (x : cost_category_inherited_value_dimension_name) =
  match x with
  | TAG -> `String "TAG"
  | LINKED_ACCOUNT_NAME -> `String "LINKED_ACCOUNT_NAME"
  | Unknown_value v -> `String v

let cost_category_inherited_value_dimension_to_yojson (x : cost_category_inherited_value_dimension)
    =
  assoc_to_yojson
    [
      ("DimensionKey", option_to_yojson generic_string_to_yojson x.dimension_key);
      ( "DimensionName",
        option_to_yojson cost_category_inherited_value_dimension_name_to_yojson x.dimension_name );
    ]

let cost_category_rule_type_to_yojson (x : cost_category_rule_type) =
  match x with
  | INHERITED_VALUE -> `String "INHERITED_VALUE"
  | REGULAR -> `String "REGULAR"
  | Unknown_value v -> `String v

let cost_category_rule_to_yojson (x : cost_category_rule) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson cost_category_rule_type_to_yojson x.type_);
      ( "InheritedValue",
        option_to_yojson cost_category_inherited_value_dimension_to_yojson x.inherited_value );
      ("Rule", option_to_yojson expression_to_yojson x.rule);
      ("Value", option_to_yojson cost_category_value_to_yojson x.value);
    ]

let cost_category_rules_list_to_yojson tree = list_to_yojson cost_category_rule_to_yojson tree

let cost_category_split_charge_rule_targets_list_to_yojson tree =
  list_to_yojson generic_string_to_yojson tree

let cost_category_split_charge_method_to_yojson (x : cost_category_split_charge_method) =
  match x with
  | EVEN -> `String "EVEN"
  | PROPORTIONAL -> `String "PROPORTIONAL"
  | FIXED -> `String "FIXED"
  | Unknown_value v -> `String v

let cost_category_split_charge_rule_parameter_type_to_yojson
    (x : cost_category_split_charge_rule_parameter_type) =
  match x with
  | ALLOCATION_PERCENTAGES -> `String "ALLOCATION_PERCENTAGES"
  | Unknown_value v -> `String v

let cost_category_split_charge_rule_parameter_values_list_to_yojson tree =
  list_to_yojson generic_string_to_yojson tree

let cost_category_split_charge_rule_parameter_to_yojson
    (x : cost_category_split_charge_rule_parameter) =
  assoc_to_yojson
    [
      ("Values", Some (cost_category_split_charge_rule_parameter_values_list_to_yojson x.values));
      ("Type", Some (cost_category_split_charge_rule_parameter_type_to_yojson x.type_));
    ]

let cost_category_split_charge_rule_parameters_list_to_yojson tree =
  list_to_yojson cost_category_split_charge_rule_parameter_to_yojson tree

let cost_category_split_charge_rule_to_yojson (x : cost_category_split_charge_rule) =
  assoc_to_yojson
    [
      ( "Parameters",
        option_to_yojson cost_category_split_charge_rule_parameters_list_to_yojson x.parameters );
      ("Method", Some (cost_category_split_charge_method_to_yojson x.method_));
      ("Targets", Some (cost_category_split_charge_rule_targets_list_to_yojson x.targets));
      ("Source", Some (generic_string_to_yojson x.source));
    ]

let cost_category_split_charge_rules_list_to_yojson tree =
  list_to_yojson cost_category_split_charge_rule_to_yojson tree

let update_cost_category_definition_request_to_yojson (x : update_cost_category_definition_request)
    =
  assoc_to_yojson
    [
      ( "SplitChargeRules",
        option_to_yojson cost_category_split_charge_rules_list_to_yojson x.split_charge_rules );
      ("DefaultValue", option_to_yojson cost_category_value_to_yojson x.default_value);
      ("Rules", Some (cost_category_rules_list_to_yojson x.rules));
      ("RuleVersion", Some (cost_category_rule_version_to_yojson x.rule_version));
      ("EffectiveStart", option_to_yojson zoned_date_time_to_yojson x.effective_start);
      ("CostCategoryArn", Some (arn_to_yojson x.cost_category_arn));
    ]

let cost_allocation_tag_status_to_yojson (x : cost_allocation_tag_status) =
  match x with
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let cost_allocation_tag_status_entry_to_yojson (x : cost_allocation_tag_status_entry) =
  assoc_to_yojson
    [
      ("Status", Some (cost_allocation_tag_status_to_yojson x.status));
      ("TagKey", Some (tag_key_to_yojson x.tag_key));
    ]

let cost_allocation_tag_status_list_to_yojson tree =
  list_to_yojson cost_allocation_tag_status_entry_to_yojson tree

let update_cost_allocation_tags_status_request_to_yojson
    (x : update_cost_allocation_tags_status_request) =
  assoc_to_yojson
    [
      ( "CostAllocationTagsStatus",
        Some (cost_allocation_tag_status_list_to_yojson x.cost_allocation_tags_status) );
    ]

let nullable_non_negative_double_to_yojson = double_to_yojson

let anomaly_subscription_frequency_to_yojson (x : anomaly_subscription_frequency) =
  match x with
  | WEEKLY -> `String "WEEKLY"
  | IMMEDIATE -> `String "IMMEDIATE"
  | DAILY -> `String "DAILY"
  | Unknown_value v -> `String v

let monitor_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree
let subscriber_address_to_yojson = string_to_yojson

let subscriber_type_to_yojson (x : subscriber_type) =
  match x with SNS -> `String "SNS" | EMAIL -> `String "EMAIL" | Unknown_value v -> `String v

let subscriber_status_to_yojson (x : subscriber_status) =
  match x with
  | DECLINED -> `String "DECLINED"
  | CONFIRMED -> `String "CONFIRMED"
  | Unknown_value v -> `String v

let subscriber_to_yojson (x : subscriber) =
  assoc_to_yojson
    [
      ("Status", option_to_yojson subscriber_status_to_yojson x.status);
      ("Type", option_to_yojson subscriber_type_to_yojson x.type_);
      ("Address", option_to_yojson subscriber_address_to_yojson x.address);
    ]

let subscribers_to_yojson tree = list_to_yojson subscriber_to_yojson tree

let update_anomaly_subscription_request_to_yojson (x : update_anomaly_subscription_request) =
  assoc_to_yojson
    [
      ("ThresholdExpression", option_to_yojson expression_to_yojson x.threshold_expression);
      ("SubscriptionName", option_to_yojson generic_string_to_yojson x.subscription_name);
      ("Subscribers", option_to_yojson subscribers_to_yojson x.subscribers);
      ("MonitorArnList", option_to_yojson monitor_arn_list_to_yojson x.monitor_arn_list);
      ("Frequency", option_to_yojson anomaly_subscription_frequency_to_yojson x.frequency);
      ("Threshold", option_to_yojson nullable_non_negative_double_to_yojson x.threshold);
      ("SubscriptionArn", Some (generic_string_to_yojson x.subscription_arn));
    ]

let update_anomaly_monitor_request_to_yojson (x : update_anomaly_monitor_request) =
  assoc_to_yojson
    [
      ("MonitorName", option_to_yojson generic_string_to_yojson x.monitor_name);
      ("MonitorArn", Some (generic_string_to_yojson x.monitor_arn));
    ]

let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_key_list_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTagKeys", Some (resource_tag_key_list_to_yojson x.resource_tag_keys));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let numeric_operator_to_yojson (x : numeric_operator) =
  match x with
  | BETWEEN -> `String "BETWEEN"
  | LESS_THAN -> `String "LESS_THAN"
  | GREATER_THAN -> `String "GREATER_THAN"
  | LESS_THAN_OR_EQUAL -> `String "LESS_THAN_OR_EQUAL"
  | GREATER_THAN_OR_EQUAL -> `String "GREATER_THAN_OR_EQUAL"
  | EQUAL -> `String "EQUAL"
  | Unknown_value v -> `String v

let generic_double_to_yojson = double_to_yojson

let total_impact_filter_to_yojson (x : total_impact_filter) =
  assoc_to_yojson
    [
      ("EndValue", option_to_yojson generic_double_to_yojson x.end_value);
      ("StartValue", Some (generic_double_to_yojson x.start_value));
      ("NumericOperator", Some (numeric_operator_to_yojson x.numeric_operator));
    ]

let term_in_years_to_yojson (x : term_in_years) =
  match x with
  | THREE_YEARS -> `String "THREE_YEARS"
  | ONE_YEAR -> `String "ONE_YEAR"
  | Unknown_value v -> `String v

let generic_boolean_to_yojson = bool_to_yojson
let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("Value", Some (resource_tag_value_to_yojson x.value));
      ("Key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tag_list_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTags", Some (resource_tag_list_to_yojson x.resource_tags));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let supported_savings_plans_type_to_yojson (x : supported_savings_plans_type) =
  match x with
  | DATABASE_SP -> `String "DATABASE_SP"
  | SAGEMAKER_SP -> `String "SAGEMAKER_SP"
  | EC2_INSTANCE_SP -> `String "EC2_INSTANCE_SP"
  | COMPUTE_SP -> `String "COMPUTE_SP"
  | Unknown_value v -> `String v

let recommendation_id_to_yojson = string_to_yojson
let start_savings_plans_purchase_recommendation_generation_request_to_yojson = unit_to_yojson

let start_cost_allocation_tag_backfill_request_to_yojson
    (x : start_cost_allocation_tag_backfill_request) =
  assoc_to_yojson [ ("BackfillFrom", Some (zoned_date_time_to_yojson x.backfill_from)) ]

let analysis_id_to_yojson = string_to_yojson

let account_scope_to_yojson (x : account_scope) =
  match x with
  | LINKED -> `String "LINKED"
  | PAYER -> `String "PAYER"
  | Unknown_value v -> `String v

let account_id_to_yojson = string_to_yojson

let analysis_type_to_yojson (x : analysis_type) =
  match x with
  | TARGET_AVERAGE_COVERAGE -> `String "TARGET_AVERAGE_COVERAGE"
  | CUSTOM_COMMITMENT -> `String "CUSTOM_COMMITMENT"
  | MAX_SAVINGS -> `String "MAX_SAVINGS"
  | Unknown_value v -> `String v

let payment_option_to_yojson (x : payment_option) =
  match x with
  | HEAVY_UTILIZATION -> `String "HEAVY_UTILIZATION"
  | MEDIUM_UTILIZATION -> `String "MEDIUM_UTILIZATION"
  | LIGHT_UTILIZATION -> `String "LIGHT_UTILIZATION"
  | ALL_UPFRONT -> `String "ALL_UPFRONT"
  | PARTIAL_UPFRONT -> `String "PARTIAL_UPFRONT"
  | NO_UPFRONT -> `String "NO_UPFRONT"
  | Unknown_value v -> `String v

let savings_plans_commitment_to_yojson = double_to_yojson

let savings_plans_to_yojson (x : savings_plans) =
  assoc_to_yojson
    [
      ("OfferingId", option_to_yojson generic_string_to_yojson x.offering_id);
      ( "SavingsPlansCommitment",
        option_to_yojson savings_plans_commitment_to_yojson x.savings_plans_commitment );
      ("TermInYears", option_to_yojson term_in_years_to_yojson x.term_in_years);
      ("InstanceFamily", option_to_yojson generic_string_to_yojson x.instance_family);
      ("Region", option_to_yojson generic_string_to_yojson x.region);
      ( "SavingsPlansType",
        option_to_yojson supported_savings_plans_type_to_yojson x.savings_plans_type );
      ("PaymentOption", option_to_yojson payment_option_to_yojson x.payment_option);
    ]

let savings_plans_to_add_to_yojson tree = list_to_yojson savings_plans_to_yojson tree
let savings_plans_id_to_yojson = string_to_yojson
let savings_plans_to_exclude_to_yojson tree = list_to_yojson savings_plans_id_to_yojson tree
let savings_plans_target_coverage_to_yojson = int_to_yojson

let savings_plans_purchase_analysis_configuration_to_yojson
    (x : savings_plans_purchase_analysis_configuration) =
  assoc_to_yojson
    [
      ( "SavingsPlansTargetCoverage",
        option_to_yojson savings_plans_target_coverage_to_yojson x.savings_plans_target_coverage );
      ("LookBackTimePeriod", Some (date_interval_to_yojson x.look_back_time_period));
      ( "SavingsPlansToExclude",
        option_to_yojson savings_plans_to_exclude_to_yojson x.savings_plans_to_exclude );
      ("SavingsPlansToAdd", Some (savings_plans_to_add_to_yojson x.savings_plans_to_add));
      ("AnalysisType", Some (analysis_type_to_yojson x.analysis_type));
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("AccountScope", option_to_yojson account_scope_to_yojson x.account_scope);
    ]

let commitment_purchase_analysis_configuration_to_yojson
    (x : commitment_purchase_analysis_configuration) =
  assoc_to_yojson
    [
      ( "SavingsPlansPurchaseAnalysisConfiguration",
        option_to_yojson savings_plans_purchase_analysis_configuration_to_yojson
          x.savings_plans_purchase_analysis_configuration );
    ]

let start_commitment_purchase_analysis_request_to_yojson
    (x : start_commitment_purchase_analysis_request) =
  assoc_to_yojson
    [
      ( "CommitmentPurchaseAnalysisConfiguration",
        Some
          (commitment_purchase_analysis_configuration_to_yojson
             x.commitment_purchase_analysis_configuration) );
    ]

let sort_order_to_yojson (x : sort_order) =
  match x with
  | DESCENDING -> `String "DESCENDING"
  | ASCENDING -> `String "ASCENDING"
  | Unknown_value v -> `String v

let sort_definition_key_to_yojson = string_to_yojson

let sort_definition_to_yojson (x : sort_definition) =
  assoc_to_yojson
    [
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("Key", Some (sort_definition_key_to_yojson x.key));
    ]

let sort_definitions_to_yojson tree = list_to_yojson sort_definition_to_yojson tree

let offering_class_to_yojson (x : offering_class) =
  match x with
  | CONVERTIBLE -> `String "CONVERTIBLE"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let ec2_specification_to_yojson (x : ec2_specification) =
  assoc_to_yojson [ ("OfferingClass", option_to_yojson offering_class_to_yojson x.offering_class) ]

let service_specification_to_yojson (x : service_specification) =
  assoc_to_yojson
    [ ("EC2Specification", option_to_yojson ec2_specification_to_yojson x.ec2_specification) ]

let search_string_to_yojson = string_to_yojson
let recommendation_detail_id_to_yojson = string_to_yojson

let lookback_period_in_days_to_yojson (x : lookback_period_in_days) =
  match x with
  | SIXTY_DAYS -> `String "SIXTY_DAYS"
  | THIRTY_DAYS -> `String "THIRTY_DAYS"
  | SEVEN_DAYS -> `String "SEVEN_DAYS"
  | Unknown_value v -> `String v

let savings_plans_data_type_to_yojson (x : savings_plans_data_type) =
  match x with
  | SAVINGS -> `String "SAVINGS"
  | AMORTIZED_COMMITMENT -> `String "AMORTIZED_COMMITMENT"
  | UTILIZATION -> `String "UTILIZATION"
  | ATTRIBUTES -> `String "ATTRIBUTES"
  | Unknown_value v -> `String v

let savings_plans_data_types_to_yojson tree = list_to_yojson savings_plans_data_type_to_yojson tree

let recommendation_target_to_yojson (x : recommendation_target) =
  match x with
  | CROSS_INSTANCE_FAMILY -> `String "CROSS_INSTANCE_FAMILY"
  | SAME_INSTANCE_FAMILY -> `String "SAME_INSTANCE_FAMILY"
  | Unknown_value v -> `String v

let rightsizing_recommendation_configuration_to_yojson
    (x : rightsizing_recommendation_configuration) =
  assoc_to_yojson
    [
      ("BenefitsConsidered", Some (generic_boolean_to_yojson x.benefits_considered));
      ("RecommendationTarget", Some (recommendation_target_to_yojson x.recommendation_target));
    ]

let metric_name_to_yojson = string_to_yojson
let resource_type_to_yojson = string_to_yojson
let resource_types_filter_input_to_yojson tree = list_to_yojson resource_type_to_yojson tree
let recommendations_page_size_to_yojson = int_to_yojson
let recommendation_id_list_to_yojson tree = list_to_yojson recommendation_id_to_yojson tree

let anomaly_feedback_type_to_yojson (x : anomaly_feedback_type) =
  match x with
  | PLANNED_ACTIVITY -> `String "PLANNED_ACTIVITY"
  | NO -> `String "NO"
  | YES -> `String "YES"
  | Unknown_value v -> `String v

let provide_anomaly_feedback_request_to_yojson (x : provide_anomaly_feedback_request) =
  assoc_to_yojson
    [
      ("Feedback", Some (anomaly_feedback_type_to_yojson x.feedback));
      ("AnomalyId", Some (generic_string_to_yojson x.anomaly_id));
    ]

let prediction_interval_level_to_yojson = int_to_yojson
let page_size_to_yojson = int_to_yojson
let non_negative_integer_to_yojson = int_to_yojson
let next_page_token_to_yojson = string_to_yojson

let monitor_type_to_yojson (x : monitor_type) =
  match x with
  | CUSTOM -> `String "CUSTOM"
  | DIMENSIONAL -> `String "DIMENSIONAL"
  | Unknown_value v -> `String v

let monitor_dimension_to_yojson (x : monitor_dimension) =
  match x with
  | COST_CATEGORY -> `String "COST_CATEGORY"
  | TAG -> `String "TAG"
  | LINKED_ACCOUNT -> `String "LINKED_ACCOUNT"
  | SERVICE -> `String "SERVICE"
  | Unknown_value v -> `String v

let metric_names_to_yojson tree = list_to_yojson metric_name_to_yojson tree

let metric_to_yojson (x : metric) =
  match x with
  | NORMALIZED_USAGE_AMOUNT -> `String "NORMALIZED_USAGE_AMOUNT"
  | USAGE_QUANTITY -> `String "USAGE_QUANTITY"
  | NET_AMORTIZED_COST -> `String "NET_AMORTIZED_COST"
  | NET_UNBLENDED_COST -> `String "NET_UNBLENDED_COST"
  | AMORTIZED_COST -> `String "AMORTIZED_COST"
  | UNBLENDED_COST -> `String "UNBLENDED_COST"
  | BLENDED_COST -> `String "BLENDED_COST"
  | Unknown_value v -> `String v

let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (arn_to_yojson x.resource_arn)) ]

let generation_status_to_yojson (x : generation_status) =
  match x with
  | FAILED -> `String "FAILED"
  | PROCESSING -> `String "PROCESSING"
  | SUCCEEDED -> `String "SUCCEEDED"
  | Unknown_value v -> `String v

let list_savings_plans_purchase_recommendation_generation_request_to_yojson
    (x : list_savings_plans_purchase_recommendation_generation_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("PageSize", option_to_yojson recommendations_page_size_to_yojson x.page_size);
      ("RecommendationIds", option_to_yojson recommendation_id_list_to_yojson x.recommendation_ids);
      ("GenerationStatus", option_to_yojson generation_status_to_yojson x.generation_status);
    ]

let cost_category_max_results_to_yojson = int_to_yojson

let list_cost_category_resource_associations_request_to_yojson
    (x : list_cost_category_resource_associations_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson cost_category_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("CostCategoryArn", option_to_yojson arn_to_yojson x.cost_category_arn);
    ]

let list_cost_category_definitions_request_to_yojson (x : list_cost_category_definitions_request) =
  assoc_to_yojson
    [
      ( "SupportedResourceTypes",
        option_to_yojson resource_types_filter_input_to_yojson x.supported_resource_types );
      ("MaxResults", option_to_yojson cost_category_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("EffectiveOn", option_to_yojson zoned_date_time_to_yojson x.effective_on);
    ]

let cost_allocation_tag_type_to_yojson (x : cost_allocation_tag_type) =
  match x with
  | USER_DEFINED -> `String "UserDefined"
  | AWS_GENERATED -> `String "AWSGenerated"
  | Unknown_value v -> `String v

let cost_allocation_tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree
let cost_allocation_tags_max_results_to_yojson = int_to_yojson

let list_cost_allocation_tags_request_to_yojson (x : list_cost_allocation_tags_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson cost_allocation_tags_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("Type", option_to_yojson cost_allocation_tag_type_to_yojson x.type_);
      ("TagKeys", option_to_yojson cost_allocation_tag_key_list_to_yojson x.tag_keys);
      ("Status", option_to_yojson cost_allocation_tag_status_to_yojson x.status);
    ]

let list_cost_allocation_tag_backfill_history_request_to_yojson
    (x : list_cost_allocation_tag_backfill_history_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson cost_allocation_tags_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
    ]

let analysis_status_to_yojson (x : analysis_status) =
  match x with
  | FAILED -> `String "FAILED"
  | PROCESSING -> `String "PROCESSING"
  | SUCCEEDED -> `String "SUCCEEDED"
  | Unknown_value v -> `String v

let analyses_page_size_to_yojson = int_to_yojson
let analysis_ids_to_yojson tree = list_to_yojson analysis_id_to_yojson tree

let list_commitment_purchase_analyses_request_to_yojson
    (x : list_commitment_purchase_analyses_request) =
  assoc_to_yojson
    [
      ("AnalysisIds", option_to_yojson analysis_ids_to_yojson x.analysis_ids);
      ("PageSize", option_to_yojson analyses_page_size_to_yojson x.page_size);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("AnalysisStatus", option_to_yojson analysis_status_to_yojson x.analysis_status);
    ]

let group_definition_type_to_yojson (x : group_definition_type) =
  match x with
  | COST_CATEGORY -> `String "COST_CATEGORY"
  | TAG -> `String "TAG"
  | DIMENSION -> `String "DIMENSION"
  | Unknown_value v -> `String v

let group_definition_key_to_yojson = string_to_yojson

let group_definition_to_yojson (x : group_definition) =
  assoc_to_yojson
    [
      ("Key", option_to_yojson group_definition_key_to_yojson x.key);
      ("Type", option_to_yojson group_definition_type_to_yojson x.type_);
    ]

let group_definitions_to_yojson tree = list_to_yojson group_definition_to_yojson tree

let granularity_to_yojson (x : granularity) =
  match x with
  | HOURLY -> `String "HOURLY"
  | MONTHLY -> `String "MONTHLY"
  | DAILY -> `String "DAILY"
  | Unknown_value v -> `String v

let billing_view_arn_to_yojson = string_to_yojson

let get_usage_forecast_request_to_yojson (x : get_usage_forecast_request) =
  assoc_to_yojson
    [
      ( "PredictionIntervalLevel",
        option_to_yojson prediction_interval_level_to_yojson x.prediction_interval_level );
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", Some (granularity_to_yojson x.granularity));
      ("Metric", Some (metric_to_yojson x.metric));
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_tags_request_to_yojson (x : get_tags_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("SortBy", option_to_yojson sort_definitions_to_yojson x.sort_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("TagKey", option_to_yojson tag_key_to_yojson x.tag_key);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
      ("SearchString", option_to_yojson search_string_to_yojson x.search_string);
    ]

let get_savings_plans_utilization_request_to_yojson (x : get_savings_plans_utilization_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson sort_definition_to_yojson x.sort_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", option_to_yojson granularity_to_yojson x.granularity);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_savings_plans_utilization_details_request_to_yojson
    (x : get_savings_plans_utilization_details_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson sort_definition_to_yojson x.sort_by);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("DataType", option_to_yojson savings_plans_data_types_to_yojson x.data_type);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_savings_plans_purchase_recommendation_request_to_yojson
    (x : get_savings_plans_purchase_recommendation_request) =
  assoc_to_yojson
    [
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("LookbackPeriodInDays", Some (lookback_period_in_days_to_yojson x.lookback_period_in_days));
      ("PageSize", option_to_yojson recommendations_page_size_to_yojson x.page_size);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("AccountScope", option_to_yojson account_scope_to_yojson x.account_scope);
      ("PaymentOption", Some (payment_option_to_yojson x.payment_option));
      ("TermInYears", Some (term_in_years_to_yojson x.term_in_years));
      ("SavingsPlansType", Some (supported_savings_plans_type_to_yojson x.savings_plans_type));
    ]

let get_savings_plans_coverage_request_to_yojson (x : get_savings_plans_coverage_request) =
  assoc_to_yojson
    [
      ("SortBy", option_to_yojson sort_definition_to_yojson x.sort_by);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("Metrics", option_to_yojson metric_names_to_yojson x.metrics);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", option_to_yojson granularity_to_yojson x.granularity);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_savings_plan_purchase_recommendation_details_request_to_yojson
    (x : get_savings_plan_purchase_recommendation_details_request) =
  assoc_to_yojson
    [
      ( "RecommendationDetailId",
        Some (recommendation_detail_id_to_yojson x.recommendation_detail_id) );
    ]

let get_rightsizing_recommendation_request_to_yojson (x : get_rightsizing_recommendation_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("PageSize", option_to_yojson recommendations_page_size_to_yojson x.page_size);
      ("Service", Some (generic_string_to_yojson x.service));
      ( "Configuration",
        option_to_yojson rightsizing_recommendation_configuration_to_yojson x.configuration );
      ("Filter", option_to_yojson expression_to_yojson x.filter);
    ]

let get_reservation_utilization_request_to_yojson (x : get_reservation_utilization_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("SortBy", option_to_yojson sort_definition_to_yojson x.sort_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", option_to_yojson granularity_to_yojson x.granularity);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_reservation_purchase_recommendation_request_to_yojson
    (x : get_reservation_purchase_recommendation_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("PageSize", option_to_yojson recommendations_page_size_to_yojson x.page_size);
      ( "ServiceSpecification",
        option_to_yojson service_specification_to_yojson x.service_specification );
      ("PaymentOption", option_to_yojson payment_option_to_yojson x.payment_option);
      ("TermInYears", option_to_yojson term_in_years_to_yojson x.term_in_years);
      ( "LookbackPeriodInDays",
        option_to_yojson lookback_period_in_days_to_yojson x.lookback_period_in_days );
      ("AccountScope", option_to_yojson account_scope_to_yojson x.account_scope);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Service", Some (generic_string_to_yojson x.service));
      ("AccountId", option_to_yojson generic_string_to_yojson x.account_id);
    ]

let get_reservation_coverage_request_to_yojson (x : get_reservation_coverage_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("SortBy", option_to_yojson sort_definition_to_yojson x.sort_by);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("Metrics", option_to_yojson metric_names_to_yojson x.metrics);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", option_to_yojson granularity_to_yojson x.granularity);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let context_to_yojson (x : context) =
  match x with
  | SAVINGS_PLANS -> `String "SAVINGS_PLANS"
  | RESERVATIONS -> `String "RESERVATIONS"
  | COST_AND_USAGE -> `String "COST_AND_USAGE"
  | Unknown_value v -> `String v

let get_dimension_values_request_to_yojson (x : get_dimension_values_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("SortBy", option_to_yojson sort_definitions_to_yojson x.sort_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Context", option_to_yojson context_to_yojson x.context);
      ("Dimension", Some (dimension_to_yojson x.dimension));
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
      ("SearchString", option_to_yojson search_string_to_yojson x.search_string);
    ]

let get_cost_forecast_request_to_yojson (x : get_cost_forecast_request) =
  assoc_to_yojson
    [
      ( "PredictionIntervalLevel",
        option_to_yojson prediction_interval_level_to_yojson x.prediction_interval_level );
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", Some (granularity_to_yojson x.granularity));
      ("Metric", Some (metric_to_yojson x.metric));
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let cost_comparison_drivers_max_results_to_yojson = int_to_yojson

let get_cost_comparison_drivers_request_to_yojson (x : get_cost_comparison_drivers_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MaxResults", option_to_yojson cost_comparison_drivers_max_results_to_yojson x.max_results);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("MetricForComparison", Some (metric_name_to_yojson x.metric_for_comparison));
      ("ComparisonTimePeriod", Some (date_interval_to_yojson x.comparison_time_period));
      ("BaselineTimePeriod", Some (date_interval_to_yojson x.baseline_time_period));
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
    ]

let get_cost_categories_request_to_yojson (x : get_cost_categories_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("SortBy", option_to_yojson sort_definitions_to_yojson x.sort_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("CostCategoryName", option_to_yojson cost_category_name_to_yojson x.cost_category_name);
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
      ("SearchString", option_to_yojson search_string_to_yojson x.search_string);
    ]

let get_cost_and_usage_with_resources_request_to_yojson
    (x : get_cost_and_usage_with_resources_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("Metrics", option_to_yojson metric_names_to_yojson x.metrics);
      ("Filter", Some (expression_to_yojson x.filter));
      ("Granularity", Some (granularity_to_yojson x.granularity));
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let get_cost_and_usage_request_to_yojson (x : get_cost_and_usage_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("Metrics", Some (metric_names_to_yojson x.metrics));
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("Granularity", Some (granularity_to_yojson x.granularity));
      ("TimePeriod", Some (date_interval_to_yojson x.time_period));
    ]

let cost_and_usage_comparisons_max_results_to_yojson = int_to_yojson

let get_cost_and_usage_comparisons_request_to_yojson (x : get_cost_and_usage_comparisons_request) =
  assoc_to_yojson
    [
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MaxResults", option_to_yojson cost_and_usage_comparisons_max_results_to_yojson x.max_results);
      ("GroupBy", option_to_yojson group_definitions_to_yojson x.group_by);
      ("Filter", option_to_yojson expression_to_yojson x.filter);
      ("MetricForComparison", Some (metric_name_to_yojson x.metric_for_comparison));
      ("ComparisonTimePeriod", Some (date_interval_to_yojson x.comparison_time_period));
      ("BaselineTimePeriod", Some (date_interval_to_yojson x.baseline_time_period));
      ("BillingViewArn", option_to_yojson billing_view_arn_to_yojson x.billing_view_arn);
    ]

let get_commitment_purchase_analysis_request_to_yojson
    (x : get_commitment_purchase_analysis_request) =
  assoc_to_yojson [ ("AnalysisId", Some (analysis_id_to_yojson x.analysis_id)) ]

let approximation_dimension_to_yojson (x : approximation_dimension) =
  match x with
  | RESOURCE -> `String "RESOURCE"
  | SERVICE -> `String "SERVICE"
  | Unknown_value v -> `String v

let get_approximate_usage_records_request_to_yojson (x : get_approximate_usage_records_request) =
  assoc_to_yojson
    [
      ("ApproximationDimension", Some (approximation_dimension_to_yojson x.approximation_dimension));
      ("Services", option_to_yojson usage_services_to_yojson x.services);
      ("Granularity", Some (granularity_to_yojson x.granularity));
    ]

let anomaly_subscription_to_yojson (x : anomaly_subscription) =
  assoc_to_yojson
    [
      ("ThresholdExpression", option_to_yojson expression_to_yojson x.threshold_expression);
      ("SubscriptionName", Some (generic_string_to_yojson x.subscription_name));
      ("Frequency", Some (anomaly_subscription_frequency_to_yojson x.frequency));
      ("Threshold", option_to_yojson nullable_non_negative_double_to_yojson x.threshold);
      ("Subscribers", Some (subscribers_to_yojson x.subscribers));
      ("MonitorArnList", Some (monitor_arn_list_to_yojson x.monitor_arn_list));
      ("AccountId", option_to_yojson generic_string_to_yojson x.account_id);
      ("SubscriptionArn", option_to_yojson generic_string_to_yojson x.subscription_arn);
    ]

let get_anomaly_subscriptions_request_to_yojson (x : get_anomaly_subscriptions_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MonitorArn", option_to_yojson generic_string_to_yojson x.monitor_arn);
      ("SubscriptionArnList", option_to_yojson values_to_yojson x.subscription_arn_list);
    ]

let anomaly_monitor_to_yojson (x : anomaly_monitor) =
  assoc_to_yojson
    [
      ( "DimensionalValueCount",
        option_to_yojson non_negative_integer_to_yojson x.dimensional_value_count );
      ("MonitorSpecification", option_to_yojson expression_to_yojson x.monitor_specification);
      ("MonitorDimension", option_to_yojson monitor_dimension_to_yojson x.monitor_dimension);
      ("MonitorType", Some (monitor_type_to_yojson x.monitor_type));
      ("LastEvaluatedDate", option_to_yojson year_month_day_to_yojson x.last_evaluated_date);
      ("LastUpdatedDate", option_to_yojson year_month_day_to_yojson x.last_updated_date);
      ("CreationDate", option_to_yojson year_month_day_to_yojson x.creation_date);
      ("MonitorName", Some (generic_string_to_yojson x.monitor_name));
      ("MonitorArn", option_to_yojson generic_string_to_yojson x.monitor_arn);
    ]

let get_anomaly_monitors_request_to_yojson (x : get_anomaly_monitors_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("MonitorArnList", option_to_yojson values_to_yojson x.monitor_arn_list);
    ]

let anomaly_date_interval_to_yojson (x : anomaly_date_interval) =
  assoc_to_yojson
    [
      ("EndDate", option_to_yojson year_month_day_to_yojson x.end_date);
      ("StartDate", Some (year_month_day_to_yojson x.start_date));
    ]

let get_anomalies_request_to_yojson (x : get_anomalies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("NextPageToken", option_to_yojson next_page_token_to_yojson x.next_page_token);
      ("TotalImpact", option_to_yojson total_impact_filter_to_yojson x.total_impact);
      ("Feedback", option_to_yojson anomaly_feedback_type_to_yojson x.feedback);
      ("DateInterval", Some (anomaly_date_interval_to_yojson x.date_interval));
      ("MonitorArn", option_to_yojson generic_string_to_yojson x.monitor_arn);
    ]

let describe_cost_category_definition_request_to_yojson
    (x : describe_cost_category_definition_request) =
  assoc_to_yojson
    [
      ("EffectiveOn", option_to_yojson zoned_date_time_to_yojson x.effective_on);
      ("CostCategoryArn", Some (arn_to_yojson x.cost_category_arn));
    ]

let delete_cost_category_definition_request_to_yojson (x : delete_cost_category_definition_request)
    =
  assoc_to_yojson [ ("CostCategoryArn", Some (arn_to_yojson x.cost_category_arn)) ]

let delete_anomaly_subscription_request_to_yojson (x : delete_anomaly_subscription_request) =
  assoc_to_yojson [ ("SubscriptionArn", Some (generic_string_to_yojson x.subscription_arn)) ]

let delete_anomaly_monitor_request_to_yojson (x : delete_anomaly_monitor_request) =
  assoc_to_yojson [ ("MonitorArn", Some (generic_string_to_yojson x.monitor_arn)) ]

let create_cost_category_definition_request_to_yojson (x : create_cost_category_definition_request)
    =
  assoc_to_yojson
    [
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ( "SplitChargeRules",
        option_to_yojson cost_category_split_charge_rules_list_to_yojson x.split_charge_rules );
      ("DefaultValue", option_to_yojson cost_category_value_to_yojson x.default_value);
      ("Rules", Some (cost_category_rules_list_to_yojson x.rules));
      ("RuleVersion", Some (cost_category_rule_version_to_yojson x.rule_version));
      ("EffectiveStart", option_to_yojson zoned_date_time_to_yojson x.effective_start);
      ("Name", Some (cost_category_name_to_yojson x.name));
    ]

let create_anomaly_subscription_request_to_yojson (x : create_anomaly_subscription_request) =
  assoc_to_yojson
    [
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ("AnomalySubscription", Some (anomaly_subscription_to_yojson x.anomaly_subscription));
    ]

let create_anomaly_monitor_request_to_yojson (x : create_anomaly_monitor_request) =
  assoc_to_yojson
    [
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ("AnomalyMonitor", Some (anomaly_monitor_to_yojson x.anomaly_monitor));
    ]
