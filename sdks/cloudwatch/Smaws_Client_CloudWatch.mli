[@@@ocaml.text
"Amazon CloudWatch enables you to publish, monitor, and manage various metrics, as well as \
 configure alarm actions based on data from metrics. This guide provides detailed information \
 about CloudWatch actions, data types, parameters, and errors. For more information about \
 CloudWatch features, see {{: https://aws.amazon.com/cloudwatch }Amazon CloudWatch} and the {i \
 Amazon CloudWatch User Guide}.\n\n\
\ For information about the metrics that other Amazon Web Services products send to CloudWatch, \
 see the {{: \
 https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html \
 }Amazon CloudWatch Metrics and Dimensions Reference} in the {i Amazon CloudWatch User Guide}.\n\n\
\ Use the following links to get started using the CloudWatch Query API:\n\n\
\ : An alphabetical list of all CloudWatch actions.\n\n\
\ : An alphabetical list of all CloudWatch data types.\n\n\
\  [CommonParameters]: Parameters that all Query actions can use.\n\n\
\  [CommonErrors]: Client and server errors that all actions can return.\n\n\
\  {{: https://docs.aws.amazon.com/general/latest/gr/rande.html#cw_region }Regions and Endpoints}: \
 Supported regions and endpoints for all Amazon Web Services products.\n\n\
\ Alternatively, you can use one of the {{: https://aws.amazon.com/tools/#sdk }Amazon Web Services \
 SDKs} to access CloudWatch using an API tailored to your programming language or platform.\n\n\
\ Developers in the Amazon Web Services developer community also provide their own libraries, \
 which you can find at the following Amazon Web Services developer centers:\n\n\
\  {{: http://aws.amazon.com/java/ }Java Developer Center} \n\n\
\  {{: http://aws.amazon.com/javascript/ }JavaScript Developer Center} \n\n\
\  {{: http://aws.amazon.com/mobile/ }Amazon Web Services Mobile Services} \n\n\
\  {{: http://aws.amazon.com/php/ }PHP Developer Center} \n\n\
\  {{: http://aws.amazon.com/python/ }Python Developer Center} \n\n\
\  {{: http://aws.amazon.com/ruby/ }Ruby Developer Center} \n\n\
\  {{: http://aws.amazon.com/net/ }Windows and .NET Developer Center}\n\n\
 CloudWatch client library built on EIO."]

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
