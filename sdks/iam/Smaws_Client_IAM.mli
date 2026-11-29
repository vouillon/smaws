[@@@ocaml.text
"Identity and Access Management (IAM) is a web service for securely controlling access to Amazon \
 Web Services services. With IAM, you can centrally manage users, security credentials such as \
 access keys, and permissions that control which Amazon Web Services resources users and \
 applications can access. For more information about IAM, see {{: http://aws.amazon.com/iam/ \
 }Identity and Access Management (IAM)} and the {{: \
 https://docs.aws.amazon.com/IAM/latest/UserGuide/ }Identity and Access Management User Guide}.\n\n\
\  {b Programmatic access to IAM} \n\n\
\ We recommend that you use the Amazon Web Services SDKs to make programmatic API calls to IAM. \
 The Amazon Web Services SDKs consist of libraries and sample code for various programming \
 languages and platforms (for example, Java, Ruby, .NET, iOS, and Android). The SDKs provide a \
 convenient way to create programmatic access to IAM and Amazon Web Services. For example, the \
 SDKs take care of tasks such as cryptographically signing requests, managing errors, and retrying \
 requests automatically. For more information, see {{: http://aws.amazon.com/tools/ }Tools to \
 build on Amazon Web Services}.\n\n\
\ Alternatively, you can also use the IAM Query API to make direct calls to the IAM service. For \
 more information about calling the IAM Query API, see {{: \
 https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html }Making query requests} \
 in the {i Identity and Access Management User Guide}. IAM supports GET and POST requests for all \
 actions. That is, the API does not require you to use GET for some actions and POST for others. \
 However, GET requests are subject to the limitation size of a URL. Therefore, for operations that \
 require larger sizes, use a POST request.\n\n\
\  {b Signing requests} \n\n\
\ Requests must be signed using an access key ID and a secret access key. We strongly recommend \
 that you do not use your Amazon Web Services account access key ID and secret access key for \
 everyday work with IAM. You can use the access key ID and secret access key for an IAM user or \
 you can use the Security Token Service to generate temporary security credentials and use those \
 to sign requests.\n\n\
\ To sign requests, we recommend that you use {{: \
 https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html }Signature Version 4}. If \
 you have an existing application that uses Signature Version 2, you do not have to update it to \
 use Signature Version 4. However, some operations now require Signature Version 4. The \
 documentation for operations that require version 4 indicate this requirement.\n\n\
\  {b Additional resources} \n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/general/latest/gr/aws-security-credentials.html }Amazon \
 Web Services security credentials}. This topic provides general information about the types of \
 credentials used for accessing Amazon Web Services.} {- {{: \
 https://docs.aws.amazon.com/IAM/latest/UserGuide/IAMBestPractices.html }IAM best practices}. This \
 topic presents a list of suggestions for using the IAM service to help secure your Amazon Web \
 Services resources.} {- {{: \
 https://docs.aws.amazon.com/general/latest/gr/signing_aws_api_requests.html }Signing Amazon Web \
 Services API requests}. This set of topics walk you through the process of signing a request \
 using an access key ID and secret access key.}}\n\n\
 IAM client library built on EIO."]

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

include module type of struct
  include Builders
end

(** {1:operations Operations} *)

include module type of struct
  include Operations
end

(** {1:service Service metadata and endpoint resolution} *)

module Service_metadata = Service_metadata

(** {1:serialization Serialization and Deserialization} *)

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
