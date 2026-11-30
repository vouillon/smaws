open Types

let unit_of_xml _ = ()
let amazon_resource_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let workmail_action_of_xml i =
  let r_organization_arn = ref None in
  let r_topic_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "OrganizationArn"; "TopicArn" ] (fun tag _ ->
      match tag with
      | "OrganizationArn" ->
          r_organization_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "OrganizationArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     organization_arn = Stdlib.Option.value (( ! ) r_organization_arn) ~default:"";
     topic_arn = ( ! ) r_topic_arn;
   }
    : workmail_action)

let verify_email_identity_response_of_xml i = ()
let address_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let verification_token_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let verify_domain_identity_response_of_xml i =
  let r_verification_token = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "VerificationToken" ] (fun tag _ ->
      match tag with
      | "VerificationToken" ->
          r_verification_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VerificationToken"
                 (fun i _ -> verification_token_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ verification_token = Stdlib.Option.value (( ! ) r_verification_token) ~default:"" }
    : verify_domain_identity_response)

let verification_token_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> verification_token_of_xml i) ()

let verify_domain_dkim_response_of_xml i =
  let r_dkim_tokens = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DkimTokens" ] (fun tag _ ->
      match tag with
      | "DkimTokens" ->
          r_dkim_tokens :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DkimTokens"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> verification_token_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ dkim_tokens = Stdlib.Option.value (( ! ) r_dkim_tokens) ~default:[] }
    : verify_domain_dkim_response)

let verification_status_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "NotStarted" -> NotStarted
   | "TemporaryFailure" -> TemporaryFailure
   | "Failed" -> Failed
   | "Success" -> Success
   | "Pending" -> Pending
   | _ -> Unknown_value s
    : verification_status)

let identity_verification_attributes_of_xml i =
  let r_verification_token = ref None in
  let r_verification_status = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "VerificationToken"; "VerificationStatus" ]
    (fun tag _ ->
      match tag with
      | "VerificationToken" ->
          r_verification_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VerificationToken"
                 (fun i _ -> verification_token_of_xml i)
                 ())
      | "VerificationStatus" ->
          r_verification_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VerificationStatus"
                 (fun i _ -> verification_status_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     verification_token = ( ! ) r_verification_token;
     verification_status =
       Stdlib.Option.value (( ! ) r_verification_status)
         ~default:(Unknown_value "" : verification_status);
   }
    : identity_verification_attributes)

let identity_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let verification_attributes_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then
            r_k :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "key" (fun i _ -> identity_of_xml i) ())
          else if String.equal tag "value" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                   (fun i _ -> identity_verification_attributes_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let update_template_response_of_xml i = ()
let template_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let subject_part_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let text_part_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let html_part_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let template_of_xml i =
  let r_html_part = ref None in
  let r_text_part = ref None in
  let r_subject_part = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "HtmlPart"; "TextPart"; "SubjectPart"; "TemplateName" ] (fun tag _ ->
      match tag with
      | "HtmlPart" ->
          r_html_part :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "HtmlPart" (fun i _ -> html_part_of_xml i) ())
      | "TextPart" ->
          r_text_part :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "TextPart" (fun i _ -> text_part_of_xml i) ())
      | "SubjectPart" ->
          r_subject_part :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubjectPart"
                 (fun i _ -> subject_part_of_xml i)
                 ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     html_part = ( ! ) r_html_part;
     text_part = ( ! ) r_text_part;
     subject_part = ( ! ) r_subject_part;
     template_name = Stdlib.Option.value (( ! ) r_template_name) ~default:"";
   }
    : template)

let error_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let template_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "TemplateName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; template_name = ( ! ) r_template_name }
    : template_does_not_exist_exception)

let invalid_template_exception_of_xml i =
  let r_message = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "TemplateName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; template_name = ( ! ) r_template_name }
    : invalid_template_exception)

let update_receipt_rule_response_of_xml i = ()
let receipt_rule_set_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let receipt_rule_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let enabled_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.bool_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let tls_policy_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with "Optional" -> Optional | "Require" -> Require | _ -> Unknown_value s : tls_policy)

let recipient_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let recipients_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> recipient_of_xml i) ()

let s3_bucket_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let s3_key_prefix_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let iam_role_ar_n_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let s3_action_of_xml i =
  let r_iam_role_arn = ref None in
  let r_kms_key_arn = ref None in
  let r_object_key_prefix = ref None in
  let r_bucket_name = ref None in
  let r_topic_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "IamRoleArn"; "KmsKeyArn"; "ObjectKeyPrefix"; "BucketName"; "TopicArn" ] (fun tag _ ->
      match tag with
      | "IamRoleArn" ->
          r_iam_role_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IamRoleArn"
                 (fun i _ -> iam_role_ar_n_of_xml i)
                 ())
      | "KmsKeyArn" ->
          r_kms_key_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "KmsKeyArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | "ObjectKeyPrefix" ->
          r_object_key_prefix :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ObjectKeyPrefix"
                 (fun i _ -> s3_key_prefix_of_xml i)
                 ())
      | "BucketName" ->
          r_bucket_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BucketName"
                 (fun i _ -> s3_bucket_name_of_xml i)
                 ())
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     iam_role_arn = ( ! ) r_iam_role_arn;
     kms_key_arn = ( ! ) r_kms_key_arn;
     object_key_prefix = ( ! ) r_object_key_prefix;
     bucket_name = Stdlib.Option.value (( ! ) r_bucket_name) ~default:"";
     topic_arn = ( ! ) r_topic_arn;
   }
    : s3_action)

let bounce_smtp_reply_code_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let bounce_status_code_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let bounce_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let bounce_action_of_xml i =
  let r_sender = ref None in
  let r_message = ref None in
  let r_status_code = ref None in
  let r_smtp_reply_code = ref None in
  let r_topic_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "Sender"; "Message"; "StatusCode"; "SmtpReplyCode"; "TopicArn" ] (fun tag _ ->
      match tag with
      | "Sender" ->
          r_sender :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Sender" (fun i _ -> address_of_xml i) ())
      | "Message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Message"
                 (fun i _ -> bounce_message_of_xml i)
                 ())
      | "StatusCode" ->
          r_status_code :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StatusCode"
                 (fun i _ -> bounce_status_code_of_xml i)
                 ())
      | "SmtpReplyCode" ->
          r_smtp_reply_code :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SmtpReplyCode"
                 (fun i _ -> bounce_smtp_reply_code_of_xml i)
                 ())
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     sender = Stdlib.Option.value (( ! ) r_sender) ~default:"";
     message = Stdlib.Option.value (( ! ) r_message) ~default:"";
     status_code = ( ! ) r_status_code;
     smtp_reply_code = Stdlib.Option.value (( ! ) r_smtp_reply_code) ~default:"";
     topic_arn = ( ! ) r_topic_arn;
   }
    : bounce_action)

let invocation_type_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with "RequestResponse" -> RequestResponse | "Event" -> Event | _ -> Unknown_value s
    : invocation_type)

let lambda_action_of_xml i =
  let r_invocation_type = ref None in
  let r_function_arn = ref None in
  let r_topic_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "InvocationType"; "FunctionArn"; "TopicArn" ]
    (fun tag _ ->
      match tag with
      | "InvocationType" ->
          r_invocation_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "InvocationType"
                 (fun i _ -> invocation_type_of_xml i)
                 ())
      | "FunctionArn" ->
          r_function_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FunctionArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     invocation_type = ( ! ) r_invocation_type;
     function_arn = Stdlib.Option.value (( ! ) r_function_arn) ~default:"";
     topic_arn = ( ! ) r_topic_arn;
   }
    : lambda_action)

let stop_scope_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with "RuleSet" -> RULE_SET | _ -> Unknown_value s : stop_scope)

let stop_action_of_xml i =
  let r_topic_arn = ref None in
  let r_scope = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "TopicArn"; "Scope" ] (fun tag _ ->
      match tag with
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | "Scope" ->
          r_scope :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Scope" (fun i _ -> stop_scope_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     topic_arn = ( ! ) r_topic_arn;
     scope = Stdlib.Option.value (( ! ) r_scope) ~default:(Unknown_value "" : stop_scope);
   }
    : stop_action)

let header_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let header_value_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let add_header_action_of_xml i =
  let r_header_value = ref None in
  let r_header_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "HeaderValue"; "HeaderName" ] (fun tag _ ->
      match tag with
      | "HeaderValue" ->
          r_header_value :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HeaderValue"
                 (fun i _ -> header_value_of_xml i)
                 ())
      | "HeaderName" ->
          r_header_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HeaderName"
                 (fun i _ -> header_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     header_value = Stdlib.Option.value (( ! ) r_header_value) ~default:"";
     header_name = Stdlib.Option.value (( ! ) r_header_name) ~default:"";
   }
    : add_header_action)

let sns_action_encoding_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with "Base64" -> Base64 | "UTF-8" -> UTF8 | _ -> Unknown_value s : sns_action_encoding)

let sns_action_of_xml i =
  let r_encoding = ref None in
  let r_topic_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Encoding"; "TopicArn" ] (fun tag _ ->
      match tag with
      | "Encoding" ->
          r_encoding :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Encoding"
                 (fun i _ -> sns_action_encoding_of_xml i)
                 ())
      | "TopicArn" ->
          r_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ encoding = ( ! ) r_encoding; topic_arn = Stdlib.Option.value (( ! ) r_topic_arn) ~default:"" }
    : sns_action)

let connect_instance_arn_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let connect_action_of_xml i =
  let r_iam_role_ar_n = ref None in
  let r_instance_ar_n = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "IAMRoleARN"; "InstanceARN" ] (fun tag _ ->
      match tag with
      | "IAMRoleARN" ->
          r_iam_role_ar_n :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IAMRoleARN"
                 (fun i _ -> iam_role_ar_n_of_xml i)
                 ())
      | "InstanceARN" ->
          r_instance_ar_n :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "InstanceARN"
                 (fun i _ -> connect_instance_arn_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     iam_role_ar_n = Stdlib.Option.value (( ! ) r_iam_role_ar_n) ~default:"";
     instance_ar_n = Stdlib.Option.value (( ! ) r_instance_ar_n) ~default:"";
   }
    : connect_action)

let receipt_action_of_xml i =
  let r_connect_action = ref None in
  let r_sns_action = ref None in
  let r_add_header_action = ref None in
  let r_stop_action = ref None in
  let r_lambda_action = ref None in
  let r_workmail_action = ref None in
  let r_bounce_action = ref None in
  let r_s3_action = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "ConnectAction";
      "SNSAction";
      "AddHeaderAction";
      "StopAction";
      "LambdaAction";
      "WorkmailAction";
      "BounceAction";
      "S3Action";
    ] (fun tag _ ->
      match tag with
      | "ConnectAction" ->
          r_connect_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConnectAction"
                 (fun i _ -> connect_action_of_xml i)
                 ())
      | "SNSAction" ->
          r_sns_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SNSAction" (fun i _ -> sns_action_of_xml i) ())
      | "AddHeaderAction" ->
          r_add_header_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AddHeaderAction"
                 (fun i _ -> add_header_action_of_xml i)
                 ())
      | "StopAction" ->
          r_stop_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StopAction"
                 (fun i _ -> stop_action_of_xml i)
                 ())
      | "LambdaAction" ->
          r_lambda_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LambdaAction"
                 (fun i _ -> lambda_action_of_xml i)
                 ())
      | "WorkmailAction" ->
          r_workmail_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "WorkmailAction"
                 (fun i _ -> workmail_action_of_xml i)
                 ())
      | "BounceAction" ->
          r_bounce_action :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BounceAction"
                 (fun i _ -> bounce_action_of_xml i)
                 ())
      | "S3Action" ->
          r_s3_action :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "S3Action" (fun i _ -> s3_action_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     connect_action = ( ! ) r_connect_action;
     sns_action = ( ! ) r_sns_action;
     add_header_action = ( ! ) r_add_header_action;
     stop_action = ( ! ) r_stop_action;
     lambda_action = ( ! ) r_lambda_action;
     workmail_action = ( ! ) r_workmail_action;
     bounce_action = ( ! ) r_bounce_action;
     s3_action = ( ! ) r_s3_action;
   }
    : receipt_action)

let receipt_actions_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> receipt_action_of_xml i) ()

let receipt_rule_of_xml i =
  let r_scan_enabled = ref None in
  let r_actions = ref None in
  let r_recipients = ref None in
  let r_tls_policy = ref None in
  let r_enabled = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "ScanEnabled"; "Actions"; "Recipients"; "TlsPolicy"; "Enabled"; "Name" ] (fun tag _ ->
      match tag with
      | "ScanEnabled" ->
          r_scan_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ScanEnabled" (fun i _ -> enabled_of_xml i) ())
      | "Actions" ->
          r_actions :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Actions"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> receipt_action_of_xml i)
                     ())
                 ())
      | "Recipients" ->
          r_recipients :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Recipients"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> recipient_of_xml i) ())
                 ())
      | "TlsPolicy" ->
          r_tls_policy :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TlsPolicy" (fun i _ -> tls_policy_of_xml i) ())
      | "Enabled" ->
          r_enabled :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Enabled" (fun i _ -> enabled_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> receipt_rule_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     scan_enabled = Some (Stdlib.Option.value (( ! ) r_scan_enabled) ~default:false);
     actions = ( ! ) r_actions;
     recipients = ( ! ) r_recipients;
     tls_policy = ( ! ) r_tls_policy;
     enabled = Some (Stdlib.Option.value (( ! ) r_enabled) ~default:false);
     name = Stdlib.Option.value (( ! ) r_name) ~default:"";
   }
    : receipt_rule)

let rule_or_rule_set_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let rule_set_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Name" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> rule_or_rule_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; name = ( ! ) r_name } : rule_set_does_not_exist_exception)

let rule_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Name" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> rule_or_rule_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; name = ( ! ) r_name } : rule_does_not_exist_exception)

let limit_exceeded_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : limit_exceeded_exception)

let invalid_sns_topic_exception_of_xml i =
  let r_message = ref None in
  let r_topic = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Topic" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Topic" ->
          r_topic :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Topic"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; topic = ( ! ) r_topic } : invalid_sns_topic_exception)

let invalid_s3_configuration_exception_of_xml i =
  let r_message = ref None in
  let r_bucket = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Bucket" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Bucket" ->
          r_bucket :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Bucket" (fun i _ -> s3_bucket_name_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; bucket = ( ! ) r_bucket } : invalid_s3_configuration_exception)

let invalid_lambda_function_exception_of_xml i =
  let r_message = ref None in
  let r_function_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "FunctionArn" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "FunctionArn" ->
          r_function_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FunctionArn"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; function_arn = ( ! ) r_function_arn }
    : invalid_lambda_function_exception)

let from_address_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let subject_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let template_content_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let success_redirection_ur_l_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let failure_redirection_ur_l_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let from_email_address_not_verified_exception_of_xml i =
  let r_message = ref None in
  let r_from_email_address = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "FromEmailAddress" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "FromEmailAddress" ->
          r_from_email_address :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FromEmailAddress"
                 (fun i _ -> from_address_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; from_email_address = ( ! ) r_from_email_address }
    : from_email_address_not_verified_exception)

let custom_verification_email_template_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_custom_verification_email_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "CustomVerificationEmailTemplateName" ]
    (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "CustomVerificationEmailTemplateName" ->
          r_custom_verification_email_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustomVerificationEmailTemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     custom_verification_email_template_name = ( ! ) r_custom_verification_email_template_name;
   }
    : custom_verification_email_template_does_not_exist_exception)

let custom_verification_email_invalid_content_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : custom_verification_email_invalid_content_exception)

let update_configuration_set_tracking_options_response_of_xml i = ()
let configuration_set_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let custom_redirect_domain_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let tracking_options_of_xml i =
  let r_custom_redirect_domain = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "CustomRedirectDomain" ] (fun tag _ ->
      match tag with
      | "CustomRedirectDomain" ->
          r_custom_redirect_domain :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustomRedirectDomain"
                 (fun i _ -> custom_redirect_domain_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ custom_redirect_domain = ( ! ) r_custom_redirect_domain } : tracking_options)

let tracking_options_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; configuration_set_name = ( ! ) r_configuration_set_name }
    : tracking_options_does_not_exist_exception)

let invalid_tracking_options_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_tracking_options_exception)

let configuration_set_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; configuration_set_name = ( ! ) r_configuration_set_name }
    : configuration_set_does_not_exist_exception)

let update_configuration_set_event_destination_response_of_xml i = ()
let event_destination_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let event_type_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "renderingFailure" -> RENDERING_FAILURE
   | "click" -> CLICK
   | "open" -> OPEN
   | "delivery" -> DELIVERY
   | "complaint" -> COMPLAINT
   | "bounce" -> BOUNCE
   | "reject" -> REJECT
   | "send" -> SEND
   | _ -> Unknown_value s
    : event_type)

let event_types_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> event_type_of_xml i) ()

let kinesis_firehose_destination_of_xml i =
  let r_delivery_stream_ar_n = ref None in
  let r_iam_role_ar_n = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DeliveryStreamARN"; "IAMRoleARN" ] (fun tag _ ->
      match tag with
      | "DeliveryStreamARN" ->
          r_delivery_stream_ar_n :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeliveryStreamARN"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | "IAMRoleARN" ->
          r_iam_role_ar_n :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IAMRoleARN"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     delivery_stream_ar_n = Stdlib.Option.value (( ! ) r_delivery_stream_ar_n) ~default:"";
     iam_role_ar_n = Stdlib.Option.value (( ! ) r_iam_role_ar_n) ~default:"";
   }
    : kinesis_firehose_destination)

let dimension_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let dimension_value_source_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "linkTag" -> LINK_TAG
   | "emailHeader" -> EMAIL_HEADER
   | "messageTag" -> MESSAGE_TAG
   | _ -> Unknown_value s
    : dimension_value_source)

let default_dimension_value_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let cloud_watch_dimension_configuration_of_xml i =
  let r_default_dimension_value = ref None in
  let r_dimension_value_source = ref None in
  let r_dimension_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "DefaultDimensionValue"; "DimensionValueSource"; "DimensionName" ] (fun tag _ ->
      match tag with
      | "DefaultDimensionValue" ->
          r_default_dimension_value :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DefaultDimensionValue"
                 (fun i _ -> default_dimension_value_of_xml i)
                 ())
      | "DimensionValueSource" ->
          r_dimension_value_source :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DimensionValueSource"
                 (fun i _ -> dimension_value_source_of_xml i)
                 ())
      | "DimensionName" ->
          r_dimension_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DimensionName"
                 (fun i _ -> dimension_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     default_dimension_value = Stdlib.Option.value (( ! ) r_default_dimension_value) ~default:"";
     dimension_value_source =
       Stdlib.Option.value (( ! ) r_dimension_value_source)
         ~default:(Unknown_value "" : dimension_value_source);
     dimension_name = Stdlib.Option.value (( ! ) r_dimension_name) ~default:"";
   }
    : cloud_watch_dimension_configuration)

let cloud_watch_dimension_configurations_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member"
    (fun i _ -> cloud_watch_dimension_configuration_of_xml i)
    ()

let cloud_watch_destination_of_xml i =
  let r_dimension_configurations = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DimensionConfigurations" ] (fun tag _ ->
      match tag with
      | "DimensionConfigurations" ->
          r_dimension_configurations :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DimensionConfigurations"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> cloud_watch_dimension_configuration_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ dimension_configurations = Stdlib.Option.value (( ! ) r_dimension_configurations) ~default:[] }
    : cloud_watch_destination)

let sns_destination_of_xml i =
  let r_topic_ar_n = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "TopicARN" ] (fun tag _ ->
      match tag with
      | "TopicARN" ->
          r_topic_ar_n :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TopicARN"
                 (fun i _ -> amazon_resource_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ topic_ar_n = Stdlib.Option.value (( ! ) r_topic_ar_n) ~default:"" } : sns_destination)

let event_destination_of_xml i =
  let r_sns_destination = ref None in
  let r_cloud_watch_destination = ref None in
  let r_kinesis_firehose_destination = ref None in
  let r_matching_event_types = ref None in
  let r_enabled = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "SNSDestination";
      "CloudWatchDestination";
      "KinesisFirehoseDestination";
      "MatchingEventTypes";
      "Enabled";
      "Name";
    ] (fun tag _ ->
      match tag with
      | "SNSDestination" ->
          r_sns_destination :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SNSDestination"
                 (fun i _ -> sns_destination_of_xml i)
                 ())
      | "CloudWatchDestination" ->
          r_cloud_watch_destination :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CloudWatchDestination"
                 (fun i _ -> cloud_watch_destination_of_xml i)
                 ())
      | "KinesisFirehoseDestination" ->
          r_kinesis_firehose_destination :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "KinesisFirehoseDestination"
                 (fun i _ -> kinesis_firehose_destination_of_xml i)
                 ())
      | "MatchingEventTypes" ->
          r_matching_event_types :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MatchingEventTypes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> event_type_of_xml i) ())
                 ())
      | "Enabled" ->
          r_enabled :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Enabled" (fun i _ -> enabled_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     sns_destination = ( ! ) r_sns_destination;
     cloud_watch_destination = ( ! ) r_cloud_watch_destination;
     kinesis_firehose_destination = ( ! ) r_kinesis_firehose_destination;
     matching_event_types = Stdlib.Option.value (( ! ) r_matching_event_types) ~default:[];
     enabled = Some (Stdlib.Option.value (( ! ) r_enabled) ~default:false);
     name = Stdlib.Option.value (( ! ) r_name) ~default:"";
   }
    : event_destination)

let invalid_sns_destination_exception_of_xml i =
  let r_message = ref None in
  let r_event_destination_name = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "message"; "EventDestinationName"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "EventDestinationName" ->
          r_event_destination_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinationName"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     event_destination_name = ( ! ) r_event_destination_name;
     configuration_set_name = ( ! ) r_configuration_set_name;
   }
    : invalid_sns_destination_exception)

let invalid_firehose_destination_exception_of_xml i =
  let r_message = ref None in
  let r_event_destination_name = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "message"; "EventDestinationName"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "EventDestinationName" ->
          r_event_destination_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinationName"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     event_destination_name = ( ! ) r_event_destination_name;
     configuration_set_name = ( ! ) r_configuration_set_name;
   }
    : invalid_firehose_destination_exception)

let invalid_cloud_watch_destination_exception_of_xml i =
  let r_message = ref None in
  let r_event_destination_name = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "message"; "EventDestinationName"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "EventDestinationName" ->
          r_event_destination_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinationName"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     event_destination_name = ( ! ) r_event_destination_name;
     configuration_set_name = ( ! ) r_configuration_set_name;
   }
    : invalid_cloud_watch_destination_exception)

let event_destination_does_not_exist_exception_of_xml i =
  let r_message = ref None in
  let r_event_destination_name = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "message"; "EventDestinationName"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "EventDestinationName" ->
          r_event_destination_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinationName"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     event_destination_name = ( ! ) r_event_destination_name;
     configuration_set_name = ( ! ) r_configuration_set_name;
   }
    : event_destination_does_not_exist_exception)

let tracking_options_already_exists_exception_of_xml i =
  let r_message = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; configuration_set_name = ( ! ) r_configuration_set_name }
    : tracking_options_already_exists_exception)

let timestamp_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let rendered_template_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let test_render_template_response_of_xml i =
  let r_rendered_template = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "RenderedTemplate" ] (fun tag _ ->
      match tag with
      | "RenderedTemplate" ->
          r_rendered_template :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "RenderedTemplate"
                 (fun i _ -> rendered_template_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ rendered_template = ( ! ) r_rendered_template } : test_render_template_response)

let missing_rendering_attribute_exception_of_xml i =
  let r_message = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "TemplateName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; template_name = ( ! ) r_template_name }
    : missing_rendering_attribute_exception)

let invalid_rendering_parameter_exception_of_xml i =
  let r_message = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "TemplateName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; template_name = ( ! ) r_template_name }
    : invalid_rendering_parameter_exception)

let template_metadata_of_xml i =
  let r_created_timestamp = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "CreatedTimestamp"; "Name" ] (fun tag _ ->
      match tag with
      | "CreatedTimestamp" ->
          r_created_timestamp :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CreatedTimestamp"
                 (fun i _ -> timestamp_of_xml i)
                 ())
      | "Name" ->
          r_name :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Name" (fun i _ -> template_name_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ created_timestamp = ( ! ) r_created_timestamp; name = ( ! ) r_name } : template_metadata)

let template_metadata_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> template_metadata_of_xml i) ()

let set_receipt_rule_position_response_of_xml i = ()
let set_identity_notification_topic_response_of_xml i = ()
let notification_topic_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let set_identity_mail_from_domain_response_of_xml i = ()
let mail_from_domain_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let behavior_on_mx_failure_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "RejectMessage" -> RejectMessage
   | "UseDefaultValue" -> UseDefaultValue
   | _ -> Unknown_value s
    : behavior_on_mx_failure)

let set_identity_headers_in_notifications_enabled_response_of_xml i = ()
let set_identity_feedback_forwarding_enabled_response_of_xml i = ()
let set_identity_dkim_enabled_response_of_xml i = ()
let set_active_receipt_rule_set_response_of_xml i = ()

let message_rejected_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : message_rejected)

let mail_from_domain_not_verified_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : mail_from_domain_not_verified_exception)

let configuration_set_sending_paused_exception_of_xml i =
  let r_message = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; configuration_set_name = ( ! ) r_configuration_set_name }
    : configuration_set_sending_paused_exception)

let account_sending_paused_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : account_sending_paused_exception)

let message_id_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let send_templated_email_response_of_xml i =
  let r_message_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = Stdlib.Option.value (( ! ) r_message_id) ~default:"" }
    : send_templated_email_response)

let address_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> address_of_xml i) ()

let send_raw_email_response_of_xml i =
  let r_message_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = Stdlib.Option.value (( ! ) r_message_id) ~default:"" } : send_raw_email_response)

let send_email_response_of_xml i =
  let r_message_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = Stdlib.Option.value (( ! ) r_message_id) ~default:"" } : send_email_response)

let production_access_not_granted_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : production_access_not_granted_exception)

let send_custom_verification_email_response_of_xml i =
  let r_message_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = ( ! ) r_message_id } : send_custom_verification_email_response)

let bulk_email_status_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "Failed" -> Failed
   | "TransientFailure" -> TransientFailure
   | "InvalidParameterValue" -> InvalidParameterValue
   | "ConfigurationSetSendingPaused" -> ConfigurationSetSendingPaused
   | "AccountSendingPaused" -> AccountSendingPaused
   | "InvalidSendingPoolName" -> InvalidSendingPoolName
   | "AccountDailyQuotaExceeded" -> AccountDailyQuotaExceeded
   | "AccountThrottled" -> AccountThrottled
   | "AccountSuspended" -> AccountSuspended
   | "TemplateDoesNotExist" -> TemplateDoesNotExist
   | "ConfigurationSetDoesNotExist" -> ConfigurationSetDoesNotExist
   | "MailFromDomainNotVerified" -> MailFromDomainNotVerified
   | "MessageRejected" -> MessageRejected
   | "Success" -> Success
   | _ -> Unknown_value s
    : bulk_email_status)

let error_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let bulk_email_destination_status_of_xml i =
  let r_message_id = ref None in
  let r_error = ref None in
  let r_status = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId"; "Error"; "Status" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | "Error" ->
          r_error :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Error" (fun i _ -> error_of_xml i) ())
      | "Status" ->
          r_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Status"
                 (fun i _ -> bulk_email_status_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = ( ! ) r_message_id; error = ( ! ) r_error; status = ( ! ) r_status }
    : bulk_email_destination_status)

let bulk_email_destination_status_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member"
    (fun i _ -> bulk_email_destination_status_of_xml i)
    ()

let send_bulk_templated_email_response_of_xml i =
  let r_status = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Status" ] (fun tag _ ->
      match tag with
      | "Status" ->
          r_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Status"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> bulk_email_destination_status_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ status = Stdlib.Option.value (( ! ) r_status) ~default:[] }
    : send_bulk_templated_email_response)

let send_bounce_response_of_xml i =
  let r_message_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MessageId" ] (fun tag _ ->
      match tag with
      | "MessageId" ->
          r_message_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MessageId" (fun i _ -> message_id_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message_id = ( ! ) r_message_id } : send_bounce_response)

let reorder_receipt_rule_set_response_of_xml i = ()

let invalid_policy_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_policy_exception)

let put_identity_policy_response_of_xml i = ()
let policy_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i
let policy_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let invalid_delivery_options_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_delivery_options_exception)

let put_configuration_set_delivery_options_response_of_xml i = ()

let delivery_options_of_xml i =
  let r_tls_policy = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "TlsPolicy" ] (fun tag _ ->
      match tag with
      | "TlsPolicy" ->
          r_tls_policy :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TlsPolicy" (fun i _ -> tls_policy_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ tls_policy = ( ! ) r_tls_policy } : delivery_options)

let list_verified_email_addresses_response_of_xml i =
  let r_verified_email_addresses = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "VerifiedEmailAddresses" ] (fun tag _ ->
      match tag with
      | "VerifiedEmailAddresses" ->
          r_verified_email_addresses :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VerifiedEmailAddresses"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> address_of_xml i) ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ verified_email_addresses = ( ! ) r_verified_email_addresses }
    : list_verified_email_addresses_response)

let next_token_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let list_templates_response_of_xml i =
  let r_next_token = ref None in
  let r_templates_metadata = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NextToken"; "TemplatesMetadata" ] (fun tag _ ->
      match tag with
      | "NextToken" ->
          r_next_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NextToken" (fun i _ -> next_token_of_xml i) ())
      | "TemplatesMetadata" ->
          r_templates_metadata :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplatesMetadata"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> template_metadata_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ next_token = ( ! ) r_next_token; templates_metadata = ( ! ) r_templates_metadata }
    : list_templates_response)

let receipt_rule_set_metadata_of_xml i =
  let r_created_timestamp = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "CreatedTimestamp"; "Name" ] (fun tag _ ->
      match tag with
      | "CreatedTimestamp" ->
          r_created_timestamp :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CreatedTimestamp"
                 (fun i _ -> timestamp_of_xml i)
                 ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> receipt_rule_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ created_timestamp = ( ! ) r_created_timestamp; name = ( ! ) r_name }
    : receipt_rule_set_metadata)

let receipt_rule_sets_lists_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> receipt_rule_set_metadata_of_xml i) ()

let list_receipt_rule_sets_response_of_xml i =
  let r_next_token = ref None in
  let r_rule_sets = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NextToken"; "RuleSets" ] (fun tag _ ->
      match tag with
      | "NextToken" ->
          r_next_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NextToken" (fun i _ -> next_token_of_xml i) ())
      | "RuleSets" ->
          r_rule_sets :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "RuleSets"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> receipt_rule_set_metadata_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ next_token = ( ! ) r_next_token; rule_sets = ( ! ) r_rule_sets }
    : list_receipt_rule_sets_response)

let receipt_filter_name_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let receipt_filter_policy_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with "Allow" -> Allow | "Block" -> Block | _ -> Unknown_value s
    : receipt_filter_policy)

let cidr_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let receipt_ip_filter_of_xml i =
  let r_cidr = ref None in
  let r_policy = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Cidr"; "Policy" ] (fun tag _ ->
      match tag with
      | "Cidr" ->
          r_cidr := Some (Smaws_Lib.Xml.Parse.Read.sequence i "Cidr" (fun i _ -> cidr_of_xml i) ())
      | "Policy" ->
          r_policy :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Policy"
                 (fun i _ -> receipt_filter_policy_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     cidr = Stdlib.Option.value (( ! ) r_cidr) ~default:"";
     policy =
       Stdlib.Option.value (( ! ) r_policy) ~default:(Unknown_value "" : receipt_filter_policy);
   }
    : receipt_ip_filter)

let receipt_filter_of_xml i =
  let r_ip_filter = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "IpFilter"; "Name" ] (fun tag _ ->
      match tag with
      | "IpFilter" ->
          r_ip_filter :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IpFilter"
                 (fun i _ -> receipt_ip_filter_of_xml i)
                 ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> receipt_filter_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     ip_filter =
       Stdlib.Option.value (( ! ) r_ip_filter)
         ~default:
           ({ cidr = ""; policy = (Unknown_value "" : receipt_filter_policy) } : receipt_ip_filter);
     name = Stdlib.Option.value (( ! ) r_name) ~default:"";
   }
    : receipt_filter)

let receipt_filter_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> receipt_filter_of_xml i) ()

let list_receipt_filters_response_of_xml i =
  let r_filters = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Filters" ] (fun tag _ ->
      match tag with
      | "Filters" ->
          r_filters :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Filters"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> receipt_filter_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ filters = ( ! ) r_filters } : list_receipt_filters_response)

let policy_name_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> policy_name_of_xml i) ()

let list_identity_policies_response_of_xml i =
  let r_policy_names = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "PolicyNames" ] (fun tag _ ->
      match tag with
      | "PolicyNames" ->
          r_policy_names :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PolicyNames"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> policy_name_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ policy_names = Stdlib.Option.value (( ! ) r_policy_names) ~default:[] }
    : list_identity_policies_response)

let identity_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> identity_of_xml i) ()

let list_identities_response_of_xml i =
  let r_next_token = ref None in
  let r_identities = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NextToken"; "Identities" ] (fun tag _ ->
      match tag with
      | "NextToken" ->
          r_next_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NextToken" (fun i _ -> next_token_of_xml i) ())
      | "Identities" ->
          r_identities :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Identities"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> identity_of_xml i) ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     next_token = ( ! ) r_next_token;
     identities = Stdlib.Option.value (( ! ) r_identities) ~default:[];
   }
    : list_identities_response)

let custom_verification_email_template_of_xml i =
  let r_failure_redirection_ur_l = ref None in
  let r_success_redirection_ur_l = ref None in
  let r_template_subject = ref None in
  let r_from_email_address = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "FailureRedirectionURL";
      "SuccessRedirectionURL";
      "TemplateSubject";
      "FromEmailAddress";
      "TemplateName";
    ] (fun tag _ ->
      match tag with
      | "FailureRedirectionURL" ->
          r_failure_redirection_ur_l :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FailureRedirectionURL"
                 (fun i _ -> failure_redirection_ur_l_of_xml i)
                 ())
      | "SuccessRedirectionURL" ->
          r_success_redirection_ur_l :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SuccessRedirectionURL"
                 (fun i _ -> success_redirection_ur_l_of_xml i)
                 ())
      | "TemplateSubject" ->
          r_template_subject :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateSubject"
                 (fun i _ -> subject_of_xml i)
                 ())
      | "FromEmailAddress" ->
          r_from_email_address :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FromEmailAddress"
                 (fun i _ -> from_address_of_xml i)
                 ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     failure_redirection_ur_l = ( ! ) r_failure_redirection_ur_l;
     success_redirection_ur_l = ( ! ) r_success_redirection_ur_l;
     template_subject = ( ! ) r_template_subject;
     from_email_address = ( ! ) r_from_email_address;
     template_name = ( ! ) r_template_name;
   }
    : custom_verification_email_template)

let custom_verification_email_templates_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member"
    (fun i _ -> custom_verification_email_template_of_xml i)
    ()

let list_custom_verification_email_templates_response_of_xml i =
  let r_next_token = ref None in
  let r_custom_verification_email_templates = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NextToken"; "CustomVerificationEmailTemplates" ]
    (fun tag _ ->
      match tag with
      | "NextToken" ->
          r_next_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NextToken" (fun i _ -> next_token_of_xml i) ())
      | "CustomVerificationEmailTemplates" ->
          r_custom_verification_email_templates :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustomVerificationEmailTemplates"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> custom_verification_email_template_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     next_token = ( ! ) r_next_token;
     custom_verification_email_templates = ( ! ) r_custom_verification_email_templates;
   }
    : list_custom_verification_email_templates_response)

let configuration_set_of_xml i =
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Name" ] (fun tag _ ->
      match tag with
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ name = Stdlib.Option.value (( ! ) r_name) ~default:"" } : configuration_set)

let configuration_sets_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> configuration_set_of_xml i) ()

let list_configuration_sets_response_of_xml i =
  let r_next_token = ref None in
  let r_configuration_sets = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NextToken"; "ConfigurationSets" ] (fun tag _ ->
      match tag with
      | "NextToken" ->
          r_next_token :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NextToken" (fun i _ -> next_token_of_xml i) ())
      | "ConfigurationSets" ->
          r_configuration_sets :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSets"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> configuration_set_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ next_token = ( ! ) r_next_token; configuration_sets = ( ! ) r_configuration_sets }
    : list_configuration_sets_response)

let get_template_response_of_xml i =
  let r_template = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Template" ] (fun tag _ ->
      match tag with
      | "Template" ->
          r_template :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Template" (fun i _ -> template_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ template = ( ! ) r_template } : get_template_response)

let counter_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.long_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let send_data_point_of_xml i =
  let r_rejects = ref None in
  let r_complaints = ref None in
  let r_bounces = ref None in
  let r_delivery_attempts = ref None in
  let r_timestamp = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "Rejects"; "Complaints"; "Bounces"; "DeliveryAttempts"; "Timestamp" ] (fun tag _ ->
      match tag with
      | "Rejects" ->
          r_rejects :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Rejects" (fun i _ -> counter_of_xml i) ())
      | "Complaints" ->
          r_complaints :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Complaints" (fun i _ -> counter_of_xml i) ())
      | "Bounces" ->
          r_bounces :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Bounces" (fun i _ -> counter_of_xml i) ())
      | "DeliveryAttempts" ->
          r_delivery_attempts :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeliveryAttempts"
                 (fun i _ -> counter_of_xml i)
                 ())
      | "Timestamp" ->
          r_timestamp :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Timestamp" (fun i _ -> timestamp_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     rejects = Some (Stdlib.Option.value (( ! ) r_rejects) ~default:0L);
     complaints = Some (Stdlib.Option.value (( ! ) r_complaints) ~default:0L);
     bounces = Some (Stdlib.Option.value (( ! ) r_bounces) ~default:0L);
     delivery_attempts = Some (Stdlib.Option.value (( ! ) r_delivery_attempts) ~default:0L);
     timestamp = ( ! ) r_timestamp;
   }
    : send_data_point)

let send_data_point_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> send_data_point_of_xml i) ()

let get_send_statistics_response_of_xml i =
  let r_send_data_points = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "SendDataPoints" ] (fun tag _ ->
      match tag with
      | "SendDataPoints" ->
          r_send_data_points :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SendDataPoints"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> send_data_point_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ send_data_points = ( ! ) r_send_data_points } : get_send_statistics_response)

let max24_hour_send_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.float_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let max_send_rate_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.float_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let sent_last24_hours_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.float_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let get_send_quota_response_of_xml i =
  let r_sent_last24_hours = ref None in
  let r_max_send_rate = ref None in
  let r_max24_hour_send = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "SentLast24Hours"; "MaxSendRate"; "Max24HourSend" ]
    (fun tag _ ->
      match tag with
      | "SentLast24Hours" ->
          r_sent_last24_hours :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SentLast24Hours"
                 (fun i _ -> sent_last24_hours_of_xml i)
                 ())
      | "MaxSendRate" ->
          r_max_send_rate :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MaxSendRate"
                 (fun i _ -> max_send_rate_of_xml i)
                 ())
      | "Max24HourSend" ->
          r_max24_hour_send :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Max24HourSend"
                 (fun i _ -> max24_hour_send_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     sent_last24_hours = Some (Stdlib.Option.value (( ! ) r_sent_last24_hours) ~default:0.);
     max_send_rate = Some (Stdlib.Option.value (( ! ) r_max_send_rate) ~default:0.);
     max24_hour_send = Some (Stdlib.Option.value (( ! ) r_max24_hour_send) ~default:0.);
   }
    : get_send_quota_response)

let get_identity_verification_attributes_response_of_xml i =
  let r_verification_attributes = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "VerificationAttributes" ] (fun tag _ ->
      match tag with
      | "VerificationAttributes" ->
          r_verification_attributes :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VerificationAttributes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "key"
                                    (fun i _ -> identity_of_xml i)
                                    ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> identity_verification_attributes_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ verification_attributes = Stdlib.Option.value (( ! ) r_verification_attributes) ~default:[] }
    : get_identity_verification_attributes_response)

let policy_map_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then
            r_k :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "key" (fun i _ -> policy_name_of_xml i) ())
          else if String.equal tag "value" then
            r_v :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "value" (fun i _ -> policy_of_xml i) ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let get_identity_policies_response_of_xml i =
  let r_policies = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Policies" ] (fun tag _ ->
      match tag with
      | "Policies" ->
          r_policies :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Policies"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "key"
                                    (fun i _ -> policy_name_of_xml i)
                                    ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> policy_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ policies = Stdlib.Option.value (( ! ) r_policies) ~default:[] }
    : get_identity_policies_response)

let identity_notification_attributes_of_xml i =
  let r_headers_in_delivery_notifications_enabled = ref None in
  let r_headers_in_complaint_notifications_enabled = ref None in
  let r_headers_in_bounce_notifications_enabled = ref None in
  let r_forwarding_enabled = ref None in
  let r_delivery_topic = ref None in
  let r_complaint_topic = ref None in
  let r_bounce_topic = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "HeadersInDeliveryNotificationsEnabled";
      "HeadersInComplaintNotificationsEnabled";
      "HeadersInBounceNotificationsEnabled";
      "ForwardingEnabled";
      "DeliveryTopic";
      "ComplaintTopic";
      "BounceTopic";
    ] (fun tag _ ->
      match tag with
      | "HeadersInDeliveryNotificationsEnabled" ->
          r_headers_in_delivery_notifications_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HeadersInDeliveryNotificationsEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | "HeadersInComplaintNotificationsEnabled" ->
          r_headers_in_complaint_notifications_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HeadersInComplaintNotificationsEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | "HeadersInBounceNotificationsEnabled" ->
          r_headers_in_bounce_notifications_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HeadersInBounceNotificationsEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | "ForwardingEnabled" ->
          r_forwarding_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ForwardingEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | "DeliveryTopic" ->
          r_delivery_topic :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeliveryTopic"
                 (fun i _ -> notification_topic_of_xml i)
                 ())
      | "ComplaintTopic" ->
          r_complaint_topic :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ComplaintTopic"
                 (fun i _ -> notification_topic_of_xml i)
                 ())
      | "BounceTopic" ->
          r_bounce_topic :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BounceTopic"
                 (fun i _ -> notification_topic_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     headers_in_delivery_notifications_enabled =
       Some (Stdlib.Option.value (( ! ) r_headers_in_delivery_notifications_enabled) ~default:false);
     headers_in_complaint_notifications_enabled =
       Some
         (Stdlib.Option.value (( ! ) r_headers_in_complaint_notifications_enabled) ~default:false);
     headers_in_bounce_notifications_enabled =
       Some (Stdlib.Option.value (( ! ) r_headers_in_bounce_notifications_enabled) ~default:false);
     forwarding_enabled = Stdlib.Option.value (( ! ) r_forwarding_enabled) ~default:false;
     delivery_topic = Stdlib.Option.value (( ! ) r_delivery_topic) ~default:"";
     complaint_topic = Stdlib.Option.value (( ! ) r_complaint_topic) ~default:"";
     bounce_topic = Stdlib.Option.value (( ! ) r_bounce_topic) ~default:"";
   }
    : identity_notification_attributes)

let notification_attributes_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then
            r_k :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "key" (fun i _ -> identity_of_xml i) ())
          else if String.equal tag "value" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                   (fun i _ -> identity_notification_attributes_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let get_identity_notification_attributes_response_of_xml i =
  let r_notification_attributes = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "NotificationAttributes" ] (fun tag _ ->
      match tag with
      | "NotificationAttributes" ->
          r_notification_attributes :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NotificationAttributes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "key"
                                    (fun i _ -> identity_of_xml i)
                                    ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> identity_notification_attributes_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ notification_attributes = Stdlib.Option.value (( ! ) r_notification_attributes) ~default:[] }
    : get_identity_notification_attributes_response)

let custom_mail_from_status_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "TemporaryFailure" -> TemporaryFailure
   | "Failed" -> Failed
   | "Success" -> Success
   | "Pending" -> Pending
   | _ -> Unknown_value s
    : custom_mail_from_status)

let identity_mail_from_domain_attributes_of_xml i =
  let r_behavior_on_mx_failure = ref None in
  let r_mail_from_domain_status = ref None in
  let r_mail_from_domain = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "BehaviorOnMXFailure"; "MailFromDomainStatus"; "MailFromDomain" ] (fun tag _ ->
      match tag with
      | "BehaviorOnMXFailure" ->
          r_behavior_on_mx_failure :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BehaviorOnMXFailure"
                 (fun i _ -> behavior_on_mx_failure_of_xml i)
                 ())
      | "MailFromDomainStatus" ->
          r_mail_from_domain_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MailFromDomainStatus"
                 (fun i _ -> custom_mail_from_status_of_xml i)
                 ())
      | "MailFromDomain" ->
          r_mail_from_domain :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MailFromDomain"
                 (fun i _ -> mail_from_domain_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     behavior_on_mx_failure =
       Stdlib.Option.value (( ! ) r_behavior_on_mx_failure)
         ~default:(Unknown_value "" : behavior_on_mx_failure);
     mail_from_domain_status =
       Stdlib.Option.value (( ! ) r_mail_from_domain_status)
         ~default:(Unknown_value "" : custom_mail_from_status);
     mail_from_domain = Stdlib.Option.value (( ! ) r_mail_from_domain) ~default:"";
   }
    : identity_mail_from_domain_attributes)

let mail_from_domain_attributes_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then
            r_k :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "key" (fun i _ -> identity_of_xml i) ())
          else if String.equal tag "value" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                   (fun i _ -> identity_mail_from_domain_attributes_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let get_identity_mail_from_domain_attributes_response_of_xml i =
  let r_mail_from_domain_attributes = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MailFromDomainAttributes" ] (fun tag _ ->
      match tag with
      | "MailFromDomainAttributes" ->
          r_mail_from_domain_attributes :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MailFromDomainAttributes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "key"
                                    (fun i _ -> identity_of_xml i)
                                    ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> identity_mail_from_domain_attributes_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     mail_from_domain_attributes =
       Stdlib.Option.value (( ! ) r_mail_from_domain_attributes) ~default:[];
   }
    : get_identity_mail_from_domain_attributes_response)

let identity_dkim_attributes_of_xml i =
  let r_dkim_tokens = ref None in
  let r_dkim_verification_status = ref None in
  let r_dkim_enabled = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "DkimTokens"; "DkimVerificationStatus"; "DkimEnabled" ] (fun tag _ ->
      match tag with
      | "DkimTokens" ->
          r_dkim_tokens :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DkimTokens"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> verification_token_of_xml i)
                     ())
                 ())
      | "DkimVerificationStatus" ->
          r_dkim_verification_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DkimVerificationStatus"
                 (fun i _ -> verification_status_of_xml i)
                 ())
      | "DkimEnabled" ->
          r_dkim_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DkimEnabled" (fun i _ -> enabled_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     dkim_tokens = ( ! ) r_dkim_tokens;
     dkim_verification_status =
       Stdlib.Option.value
         (( ! ) r_dkim_verification_status)
         ~default:(Unknown_value "" : verification_status);
     dkim_enabled = Stdlib.Option.value (( ! ) r_dkim_enabled) ~default:false;
   }
    : identity_dkim_attributes)

let dkim_attributes_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then
            r_k :=
              Some (Smaws_Lib.Xml.Parse.Read.sequence i "key" (fun i _ -> identity_of_xml i) ())
          else if String.equal tag "value" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                   (fun i _ -> identity_dkim_attributes_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let get_identity_dkim_attributes_response_of_xml i =
  let r_dkim_attributes = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DkimAttributes" ] (fun tag _ ->
      match tag with
      | "DkimAttributes" ->
          r_dkim_attributes :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DkimAttributes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "key"
                                    (fun i _ -> identity_of_xml i)
                                    ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> identity_dkim_attributes_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ dkim_attributes = Stdlib.Option.value (( ! ) r_dkim_attributes) ~default:[] }
    : get_identity_dkim_attributes_response)

let get_custom_verification_email_template_response_of_xml i =
  let r_failure_redirection_ur_l = ref None in
  let r_success_redirection_ur_l = ref None in
  let r_template_content = ref None in
  let r_template_subject = ref None in
  let r_from_email_address = ref None in
  let r_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "FailureRedirectionURL";
      "SuccessRedirectionURL";
      "TemplateContent";
      "TemplateSubject";
      "FromEmailAddress";
      "TemplateName";
    ] (fun tag _ ->
      match tag with
      | "FailureRedirectionURL" ->
          r_failure_redirection_ur_l :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FailureRedirectionURL"
                 (fun i _ -> failure_redirection_ur_l_of_xml i)
                 ())
      | "SuccessRedirectionURL" ->
          r_success_redirection_ur_l :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SuccessRedirectionURL"
                 (fun i _ -> success_redirection_ur_l_of_xml i)
                 ())
      | "TemplateContent" ->
          r_template_content :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateContent"
                 (fun i _ -> template_content_of_xml i)
                 ())
      | "TemplateSubject" ->
          r_template_subject :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateSubject"
                 (fun i _ -> subject_of_xml i)
                 ())
      | "FromEmailAddress" ->
          r_from_email_address :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FromEmailAddress"
                 (fun i _ -> from_address_of_xml i)
                 ())
      | "TemplateName" ->
          r_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     failure_redirection_ur_l = ( ! ) r_failure_redirection_ur_l;
     success_redirection_ur_l = ( ! ) r_success_redirection_ur_l;
     template_content = ( ! ) r_template_content;
     template_subject = ( ! ) r_template_subject;
     from_email_address = ( ! ) r_from_email_address;
     template_name = ( ! ) r_template_name;
   }
    : get_custom_verification_email_template_response)

let get_account_sending_enabled_response_of_xml i =
  let r_enabled = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Enabled" ] (fun tag _ ->
      match tag with
      | "Enabled" ->
          r_enabled :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Enabled" (fun i _ -> enabled_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ enabled = Some (Stdlib.Option.value (( ! ) r_enabled) ~default:false) }
    : get_account_sending_enabled_response)

let receipt_rules_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> receipt_rule_of_xml i) ()

let describe_receipt_rule_set_response_of_xml i =
  let r_rules = ref None in
  let r_metadata = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Rules"; "Metadata" ] (fun tag _ ->
      match tag with
      | "Rules" ->
          r_rules :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Rules"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> receipt_rule_of_xml i)
                     ())
                 ())
      | "Metadata" ->
          r_metadata :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Metadata"
                 (fun i _ -> receipt_rule_set_metadata_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ rules = ( ! ) r_rules; metadata = ( ! ) r_metadata } : describe_receipt_rule_set_response)

let describe_receipt_rule_response_of_xml i =
  let r_rule = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Rule" ] (fun tag _ ->
      match tag with
      | "Rule" ->
          r_rule :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Rule" (fun i _ -> receipt_rule_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ rule = ( ! ) r_rule } : describe_receipt_rule_response)

let event_destinations_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> event_destination_of_xml i) ()

let last_fresh_start_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let reputation_options_of_xml i =
  let r_last_fresh_start = ref None in
  let r_reputation_metrics_enabled = ref None in
  let r_sending_enabled = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "LastFreshStart"; "ReputationMetricsEnabled"; "SendingEnabled" ] (fun tag _ ->
      match tag with
      | "LastFreshStart" ->
          r_last_fresh_start :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LastFreshStart"
                 (fun i _ -> last_fresh_start_of_xml i)
                 ())
      | "ReputationMetricsEnabled" ->
          r_reputation_metrics_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ReputationMetricsEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | "SendingEnabled" ->
          r_sending_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SendingEnabled"
                 (fun i _ -> enabled_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     last_fresh_start = ( ! ) r_last_fresh_start;
     reputation_metrics_enabled =
       Some (Stdlib.Option.value (( ! ) r_reputation_metrics_enabled) ~default:false);
     sending_enabled = Some (Stdlib.Option.value (( ! ) r_sending_enabled) ~default:false);
   }
    : reputation_options)

let describe_configuration_set_response_of_xml i =
  let r_reputation_options = ref None in
  let r_delivery_options = ref None in
  let r_tracking_options = ref None in
  let r_event_destinations = ref None in
  let r_configuration_set = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "ReputationOptions";
      "DeliveryOptions";
      "TrackingOptions";
      "EventDestinations";
      "ConfigurationSet";
    ] (fun tag _ ->
      match tag with
      | "ReputationOptions" ->
          r_reputation_options :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ReputationOptions"
                 (fun i _ -> reputation_options_of_xml i)
                 ())
      | "DeliveryOptions" ->
          r_delivery_options :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeliveryOptions"
                 (fun i _ -> delivery_options_of_xml i)
                 ())
      | "TrackingOptions" ->
          r_tracking_options :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TrackingOptions"
                 (fun i _ -> tracking_options_of_xml i)
                 ())
      | "EventDestinations" ->
          r_event_destinations :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinations"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> event_destination_of_xml i)
                     ())
                 ())
      | "ConfigurationSet" ->
          r_configuration_set :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSet"
                 (fun i _ -> configuration_set_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     reputation_options = ( ! ) r_reputation_options;
     delivery_options = ( ! ) r_delivery_options;
     tracking_options = ( ! ) r_tracking_options;
     event_destinations = ( ! ) r_event_destinations;
     configuration_set = ( ! ) r_configuration_set;
   }
    : describe_configuration_set_response)

let describe_active_receipt_rule_set_response_of_xml i =
  let r_rules = ref None in
  let r_metadata = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Rules"; "Metadata" ] (fun tag _ ->
      match tag with
      | "Rules" ->
          r_rules :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Rules"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> receipt_rule_of_xml i)
                     ())
                 ())
      | "Metadata" ->
          r_metadata :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Metadata"
                 (fun i _ -> receipt_rule_set_metadata_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ rules = ( ! ) r_rules; metadata = ( ! ) r_metadata }
    : describe_active_receipt_rule_set_response)

let delete_template_response_of_xml i = ()

let cannot_delete_exception_of_xml i =
  let r_message = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Name" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> rule_or_rule_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; name = ( ! ) r_name } : cannot_delete_exception)

let delete_receipt_rule_set_response_of_xml i = ()
let delete_receipt_rule_response_of_xml i = ()
let delete_receipt_filter_response_of_xml i = ()
let delete_identity_policy_response_of_xml i = ()
let delete_identity_response_of_xml i = ()
let delete_configuration_set_tracking_options_response_of_xml i = ()
let delete_configuration_set_event_destination_response_of_xml i = ()
let delete_configuration_set_response_of_xml i = ()

let already_exists_exception_of_xml i =
  let r_message = ref None in
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "Name" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "Name" ->
          r_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Name"
                 (fun i _ -> rule_or_rule_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; name = ( ! ) r_name } : already_exists_exception)

let create_template_response_of_xml i = ()
let create_receipt_rule_set_response_of_xml i = ()
let create_receipt_rule_response_of_xml i = ()
let create_receipt_filter_response_of_xml i = ()

let custom_verification_email_template_already_exists_exception_of_xml i =
  let r_message = ref None in
  let r_custom_verification_email_template_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "CustomVerificationEmailTemplateName" ]
    (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "CustomVerificationEmailTemplateName" ->
          r_custom_verification_email_template_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustomVerificationEmailTemplateName"
                 (fun i _ -> template_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     custom_verification_email_template_name = ( ! ) r_custom_verification_email_template_name;
   }
    : custom_verification_email_template_already_exists_exception)

let create_configuration_set_tracking_options_response_of_xml i = ()

let event_destination_already_exists_exception_of_xml i =
  let r_message = ref None in
  let r_event_destination_name = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "message"; "EventDestinationName"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "EventDestinationName" ->
          r_event_destination_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventDestinationName"
                 (fun i _ -> event_destination_name_of_xml i)
                 ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     event_destination_name = ( ! ) r_event_destination_name;
     configuration_set_name = ( ! ) r_configuration_set_name;
   }
    : event_destination_already_exists_exception)

let create_configuration_set_event_destination_response_of_xml i = ()

let invalid_configuration_set_exception_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_configuration_set_exception)

let configuration_set_already_exists_exception_of_xml i =
  let r_message = ref None in
  let r_configuration_set_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message"; "ConfigurationSetName" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message" (fun i _ -> error_message_of_xml i) ())
      | "ConfigurationSetName" ->
          r_configuration_set_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ConfigurationSetName"
                 (fun i _ -> configuration_set_name_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message; configuration_set_name = ( ! ) r_configuration_set_name }
    : configuration_set_already_exists_exception)

let create_configuration_set_response_of_xml i = ()
let clone_receipt_rule_set_response_of_xml i = ()
