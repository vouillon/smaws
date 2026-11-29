[@@@ocaml.text
"AWS Elastic Beanstalk makes it easy for you to create, deploy, and manage scalable, \
 fault-tolerant applications running on the Amazon Web Services cloud.\n\n\
\ For more information about this product, go to the {{: http://aws.amazon.com/elasticbeanstalk/ \
 }AWS Elastic Beanstalk} details page. The location of the latest AWS Elastic Beanstalk WSDL is \
 {{: https://elasticbeanstalk.s3.amazonaws.com/doc/2010-12-01/AWSElasticBeanstalk.wsdl \
 }https://elasticbeanstalk.s3.amazonaws.com/doc/2010-12-01/AWSElasticBeanstalk.wsdl}. To install \
 the Software Development Kits (SDKs), Integrated Development Environment (IDE) Toolkits, and \
 command line tools that enable you to access the API, go to {{: http://aws.amazon.com/tools/ \
 }Tools for Amazon Web Services}.\n\n\
\  {b Endpoints} \n\n\
\ For a list of region-specific endpoints that AWS Elastic Beanstalk supports, go to {{: \
 https://docs.aws.amazon.com/general/latest/gr/rande.html#elasticbeanstalk_region }Regions and \
 Endpoints} in the {i Amazon Web Services Glossary}.\n\n\
 Elastic Beanstalk client library built on EIO."]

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
