[@@@ocaml.text
"This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF Classic} \
 in the developer guide.\n\n\
\  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer Guide}. \
 With the latest version, AWS WAF has a single set of endpoints for regional and global use. \n\n\
\  This is the {i AWS WAF Regional Classic API Reference} for using AWS WAF Classic with the AWS \
 resources, Elastic Load Balancing (ELB) Application Load Balancers and API Gateway APIs. The AWS \
 WAF Classic actions and data types listed in the reference are available for protecting Elastic \
 Load Balancing (ELB) Application Load Balancers and API Gateway APIs. You can use these actions \
 and data types by means of the endpoints listed in {{: \
 https://docs.aws.amazon.com/general/latest/gr/rande.html#waf_region }AWS Regions and Endpoints}. \
 This guide is for developers who need detailed information about the AWS WAF Classic API actions, \
 data types, and errors. For detailed information about AWS WAF Classic features and an overview \
 of how to use the AWS WAF Classic API, see the {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF Classic} \
 in the developer guide.\n\n\
 WAF Regional client library built on EIO."]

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
