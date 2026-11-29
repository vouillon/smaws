[@@@ocaml.text
"This is the latest version of the {b WAF} API, released in November, 2019. The names of the \
 entities that you use to access this API, like endpoints and namespaces, all have the versioning \
 information added, like \"V2\" or \"v2\", to distinguish from the prior version. We recommend \
 migrating your resources to this version, because it has a number of significant improvements.\n\n\
\ If you used WAF prior to this release, you can't use this WAFV2 API to access any WAF resources \
 that you created before. WAF Classic support will end on September 30, 2025. \n\n\
\ For information about WAF, including how to migrate your WAF Classic resources to this version, \
 see the {{: https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }WAF Developer \
 Guide}. \n\n\
\  WAF is a web application firewall that lets you monitor the HTTP and HTTPS requests that are \
 forwarded to a protected resource. Protected resource types include Amazon CloudFront \
 distribution, Amazon API Gateway REST API, Application Load Balancer, AppSync GraphQL API, Amazon \
 Cognito user pool, App Runner service, Amplify application, and Amazon Web Services Verified \
 Access instance. WAF also lets you control access to your content, to protect the Amazon Web \
 Services resource that WAF is monitoring. Based on conditions that you specify, such as the IP \
 addresses that requests originate from or the values of query strings, the protected resource \
 responds to requests with either the requested content, an HTTP 403 status code (Forbidden), or \
 with a custom response. \n\n\
\ This API guide is for developers who need detailed information about WAF API actions, data \
 types, and errors. For detailed information about WAF features and guidance for configuring and \
 using WAF, see the {{: https://docs.aws.amazon.com/waf/latest/developerguide/what-is-aws-waf.html \
 }WAF Developer Guide}.\n\n\
\ You can make calls using the endpoints listed in {{: \
 https://docs.aws.amazon.com/general/latest/gr/waf.html }WAF endpoints and quotas}. \n\n\
\ \n\
 {ul {- For regional resources, you can use any of the endpoints in the list. A regional \
 application can be an Application Load Balancer (ALB), an Amazon API Gateway REST API, an AppSync \
 GraphQL API, an Amazon Cognito user pool, an App Runner service, or an Amazon Web Services \
 Verified Access instance.} {- For Amazon CloudFront and Amplify, you must use the API endpoint \
 listed for US East (N. Virginia): us-east-1.}}\n\
\ Alternatively, you can use one of the Amazon Web Services SDKs to access an API that's tailored \
 to the programming language or platform that you're using. For more information, see {{: \
 http://aws.amazon.com/tools/#SDKs }Amazon Web Services SDKs}.\n\n\
 WAFV2 client library built on EIO."]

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

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
