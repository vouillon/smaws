open Types

let topic_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let topic_ar_n_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let subscription_ar_n_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let subject_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let protocol_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let next_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let message_structure_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let message_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let label_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let delegate_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let boolean__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let authenticate_on_unsubscribe_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let attribute_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let attribute_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let action_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let phone_number_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let otp_code_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let verify_sms_sandbox_phone_number_input_to_query path (x : verify_sms_sandbox_phone_number_input)
    =
  List.concat
    [
      otp_code_to_query (List.append path [ "OneTimePassword" ]) x.one_time_password;
      phone_number_string_to_query (List.append path [ "PhoneNumber" ]) x.phone_number;
    ]

let string__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let amazon_resource_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_key_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_to_query path xs

let untag_resource_request_to_query path (x : untag_resource_request) =
  List.concat
    [
      tag_key_list_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      amazon_resource_name_to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let unsubscribe_input_to_query path (x : unsubscribe_input) =
  List.concat
    [ subscription_ar_n_to_query (List.append path [ "SubscriptionArn" ]) x.subscription_arn ]

let topic_attributes_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value" attribute_name_to_query
    attribute_value_to_query path pairs

let tag_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      tag_value_to_query (List.append path [ "Value" ]) x.value;
      tag_key_to_query (List.append path [ "Key" ]) x.key;
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let tag_resource_request_to_query path (x : tag_resource_request) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tags" ]) x.tags;
      amazon_resource_name_to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let endpoint2_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let subscription_attributes_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value" attribute_name_to_query
    attribute_value_to_query path pairs

let subscribe_input_to_query path (x : subscribe_input) =
  List.concat
    [
      (match x.return_subscription_arn with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ReturnSubscriptionArn" ]) v);
      (match x.attributes with
      | None -> []
      | Some v -> subscription_attributes_map_to_query (List.append path [ "Attributes" ]) v);
      (match x.endpoint with
      | None -> []
      | Some v -> endpoint2_to_query (List.append path [ "Endpoint" ]) v);
      protocol_to_query (List.append path [ "Protocol" ]) x.protocol;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let set_topic_attributes_input_to_query path (x : set_topic_attributes_input) =
  List.concat
    [
      (match x.attribute_value with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "AttributeValue" ]) v);
      attribute_name_to_query (List.append path [ "AttributeName" ]) x.attribute_name;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let set_subscription_attributes_input_to_query path (x : set_subscription_attributes_input) =
  List.concat
    [
      (match x.attribute_value with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "AttributeValue" ]) v);
      attribute_name_to_query (List.append path [ "AttributeName" ]) x.attribute_name;
      subscription_ar_n_to_query (List.append path [ "SubscriptionArn" ]) x.subscription_arn;
    ]

let map_string_to_string_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value" string__to_query
    string__to_query path pairs

let set_sms_attributes_input_to_query path (x : set_sms_attributes_input) =
  List.concat [ map_string_to_string_to_query (List.append path [ "attributes" ]) x.attributes ]

let set_platform_application_attributes_input_to_query path
    (x : set_platform_application_attributes_input) =
  List.concat
    [
      map_string_to_string_to_query (List.append path [ "Attributes" ]) x.attributes;
      string__to_query (List.append path [ "PlatformApplicationArn" ]) x.platform_application_arn;
    ]

let set_endpoint_attributes_input_to_query path (x : set_endpoint_attributes_input) =
  List.concat
    [
      map_string_to_string_to_query (List.append path [ "Attributes" ]) x.attributes;
      string__to_query (List.append path [ "EndpointArn" ]) x.endpoint_arn;
    ]

let remove_permission_input_to_query path (x : remove_permission_input) =
  List.concat
    [
      label_to_query (List.append path [ "Label" ]) x.label;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let put_data_protection_policy_input_to_query path (x : put_data_protection_policy_input) =
  List.concat
    [
      attribute_value_to_query
        (List.append path [ "DataProtectionPolicy" ])
        x.data_protection_policy;
      topic_ar_n_to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let phone_number_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let binary_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.blob_field path v

let message_attribute_value_to_query path (x : message_attribute_value) =
  List.concat
    [
      (match x.binary_value with
      | None -> []
      | Some v -> binary_to_query (List.append path [ "BinaryValue" ]) v);
      (match x.string_value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StringValue" ]) v);
      string__to_query (List.append path [ "DataType" ]) x.data_type;
    ]

let message_attribute_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "Name" "Value" string__to_query
    message_attribute_value_to_query path pairs

let publish_input_to_query path (x : publish_input) =
  List.concat
    [
      (match x.message_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MessageGroupId" ]) v);
      (match x.message_deduplication_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MessageDeduplicationId" ]) v);
      (match x.message_attributes with
      | None -> []
      | Some v -> message_attribute_map_to_query (List.append path [ "MessageAttributes" ]) v);
      (match x.message_structure with
      | None -> []
      | Some v -> message_structure_to_query (List.append path [ "MessageStructure" ]) v);
      (match x.subject with
      | None -> []
      | Some v -> subject_to_query (List.append path [ "Subject" ]) v);
      message_to_query (List.append path [ "Message" ]) x.message;
      (match x.phone_number with
      | None -> []
      | Some v -> phone_number_to_query (List.append path [ "PhoneNumber" ]) v);
      (match x.target_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetArn" ]) v);
      (match x.topic_arn with
      | None -> []
      | Some v -> topic_ar_n_to_query (List.append path [ "TopicArn" ]) v);
    ]

let publish_batch_request_entry_to_query path (x : publish_batch_request_entry) =
  List.concat
    [
      (match x.message_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MessageGroupId" ]) v);
      (match x.message_deduplication_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MessageDeduplicationId" ]) v);
      (match x.message_attributes with
      | None -> []
      | Some v -> message_attribute_map_to_query (List.append path [ "MessageAttributes" ]) v);
      (match x.message_structure with
      | None -> []
      | Some v -> message_structure_to_query (List.append path [ "MessageStructure" ]) v);
      (match x.subject with
      | None -> []
      | Some v -> subject_to_query (List.append path [ "Subject" ]) v);
      message_to_query (List.append path [ "Message" ]) x.message;
      string__to_query (List.append path [ "Id" ]) x.id;
    ]

let publish_batch_request_entry_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" publish_batch_request_entry_to_query
    path xs

let publish_batch_input_to_query path (x : publish_batch_input) =
  List.concat
    [
      publish_batch_request_entry_list_to_query
        (List.append path [ "PublishBatchRequestEntries" ])
        x.publish_batch_request_entries;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let opt_in_phone_number_input_to_query path (x : opt_in_phone_number_input) =
  List.concat [ phone_number_to_query (List.append path [ "phoneNumber" ]) x.phone_number ]

let max_items_list_origination_numbers_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_items_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_topics_input_to_query path (x : list_topics_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_tags_for_resource_request_to_query path (x : list_tags_for_resource_request) =
  List.concat [ amazon_resource_name_to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let list_subscriptions_input_to_query path (x : list_subscriptions_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_subscriptions_by_topic_input_to_query path (x : list_subscriptions_by_topic_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let list_string_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let list_sms_sandbox_phone_numbers_input_to_query path (x : list_sms_sandbox_phone_numbers_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> max_items_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_platform_applications_input_to_query path (x : list_platform_applications_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let list_phone_numbers_opted_out_input_to_query path (x : list_phone_numbers_opted_out_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "nextToken" ]) v);
    ]

let list_origination_numbers_request_to_query path (x : list_origination_numbers_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> max_items_list_origination_numbers_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let list_endpoints_by_platform_application_input_to_query path
    (x : list_endpoints_by_platform_application_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      string__to_query (List.append path [ "PlatformApplicationArn" ]) x.platform_application_arn;
    ]

let language_code_string_to_query path (x : language_code_string) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Zh_TW -> "zh-TW"
    | Zh_CN -> "zh-CN"
    | Kr_KR -> "kr-KR"
    | Pt_BR -> "pt-BR"
    | Jp_JP -> "ja-JP"
    | It_IT -> "it-IT"
    | Fr_FR -> "fr-FR"
    | Fr_CA -> "fr-CA"
    | De_DE -> "de-DE"
    | Es_ES -> "es-ES"
    | Es_419 -> "es-419"
    | En_GB -> "en-GB"
    | En_US -> "en-US"
    | Unknown_value v -> v)

let get_topic_attributes_input_to_query path (x : get_topic_attributes_input) =
  List.concat [ topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn ]

let get_subscription_attributes_input_to_query path (x : get_subscription_attributes_input) =
  List.concat
    [ subscription_ar_n_to_query (List.append path [ "SubscriptionArn" ]) x.subscription_arn ]

let get_sms_sandbox_account_status_input_to_query path _x = []

let get_sms_attributes_input_to_query path (x : get_sms_attributes_input) =
  List.concat
    [
      (match x.attributes with
      | None -> []
      | Some v -> list_string_to_query (List.append path [ "attributes" ]) v);
    ]

let get_platform_application_attributes_input_to_query path
    (x : get_platform_application_attributes_input) =
  List.concat
    [ string__to_query (List.append path [ "PlatformApplicationArn" ]) x.platform_application_arn ]

let get_endpoint_attributes_input_to_query path (x : get_endpoint_attributes_input) =
  List.concat [ string__to_query (List.append path [ "EndpointArn" ]) x.endpoint_arn ]

let get_data_protection_policy_input_to_query path (x : get_data_protection_policy_input) =
  List.concat [ topic_ar_n_to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let delete_topic_input_to_query path (x : delete_topic_input) =
  List.concat [ topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn ]

let delete_sms_sandbox_phone_number_input_to_query path (x : delete_sms_sandbox_phone_number_input)
    =
  List.concat [ phone_number_string_to_query (List.append path [ "PhoneNumber" ]) x.phone_number ]

let delete_platform_application_input_to_query path (x : delete_platform_application_input) =
  List.concat
    [ string__to_query (List.append path [ "PlatformApplicationArn" ]) x.platform_application_arn ]

let delete_endpoint_input_to_query path (x : delete_endpoint_input) =
  List.concat [ string__to_query (List.append path [ "EndpointArn" ]) x.endpoint_arn ]

let delegates_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" delegate_to_query path xs

let create_topic_input_to_query path (x : create_topic_input) =
  List.concat
    [
      (match x.data_protection_policy with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "DataProtectionPolicy" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.attributes with
      | None -> []
      | Some v -> topic_attributes_map_to_query (List.append path [ "Attributes" ]) v);
      topic_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let create_sms_sandbox_phone_number_input_to_query path (x : create_sms_sandbox_phone_number_input)
    =
  List.concat
    [
      (match x.language_code with
      | None -> []
      | Some v -> language_code_string_to_query (List.append path [ "LanguageCode" ]) v);
      phone_number_string_to_query (List.append path [ "PhoneNumber" ]) x.phone_number;
    ]

let create_platform_endpoint_input_to_query path (x : create_platform_endpoint_input) =
  List.concat
    [
      (match x.attributes with
      | None -> []
      | Some v -> map_string_to_string_to_query (List.append path [ "Attributes" ]) v);
      (match x.custom_user_data with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomUserData" ]) v);
      string__to_query (List.append path [ "Token" ]) x.token;
      string__to_query (List.append path [ "PlatformApplicationArn" ]) x.platform_application_arn;
    ]

let create_platform_application_input_to_query path (x : create_platform_application_input) =
  List.concat
    [
      map_string_to_string_to_query (List.append path [ "Attributes" ]) x.attributes;
      string__to_query (List.append path [ "Platform" ]) x.platform;
      string__to_query (List.append path [ "Name" ]) x.name;
    ]

let confirm_subscription_input_to_query path (x : confirm_subscription_input) =
  List.concat
    [
      (match x.authenticate_on_unsubscribe with
      | None -> []
      | Some v ->
          authenticate_on_unsubscribe_to_query (List.append path [ "AuthenticateOnUnsubscribe" ]) v);
      token_to_query (List.append path [ "Token" ]) x.token;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]

let check_if_phone_number_is_opted_out_input_to_query path
    (x : check_if_phone_number_is_opted_out_input) =
  List.concat [ phone_number_to_query (List.append path [ "phoneNumber" ]) x.phone_number ]

let actions_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" action_to_query path xs

let add_permission_input_to_query path (x : add_permission_input) =
  List.concat
    [
      actions_list_to_query (List.append path [ "ActionName" ]) x.action_name;
      delegates_list_to_query (List.append path [ "AWSAccountId" ]) x.aws_account_id;
      label_to_query (List.append path [ "Label" ]) x.label;
      topic_ar_n_to_query (List.append path [ "TopicArn" ]) x.topic_arn;
    ]
