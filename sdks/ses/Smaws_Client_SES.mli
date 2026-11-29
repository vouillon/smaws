[@@@ocaml.text
"This document contains reference information for the {{: https://aws.amazon.com/ses/ }Amazon \
 Simple Email Service} (Amazon SES) API, version 2010-12-01. This document is best used in \
 conjunction with the {{: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/Welcome.html \
 }Amazon SES Developer Guide}. \n\n\
\   For a list of Amazon SES endpoints to use in service requests, see {{: \
 https://docs.aws.amazon.com/ses/latest/DeveloperGuide/regions.html }Regions and Amazon SES} in \
 the {{: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/Welcome.html }Amazon SES Developer \
 Guide}.\n\n\
\  This documentation contains reference information related to the following:\n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/ses/latest/APIReference/API_Operations.html }Amazon SES \
 API Actions}} {- {{: https://docs.aws.amazon.com/ses/latest/APIReference/API_Types.html }Amazon \
 SES API Data Types}} {- {{: \
 https://docs.aws.amazon.com/ses/latest/APIReference/CommonParameters.html }Common Parameters}} {- \
 {{: https://docs.aws.amazon.com/ses/latest/APIReference/CommonErrors.html }Common Errors}}}\n\n\
 SES client library built on EIO."]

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
