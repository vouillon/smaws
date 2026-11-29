[@@@ocaml.text
"This is the {i Amazon Web Services B2B Data Interchange API Reference}. It provides descriptions, \
 API request parameters, and the XML response for each of the B2BI API actions.\n\n\
\ B2BI enables automated exchange of EDI (electronic data interchange) based business-critical \
 transactions at cloud scale, with elasticity and pay-as-you-go pricing. Businesses use EDI \
 documents to exchange transactional data with trading partners, such as suppliers and end \
 customers, using standardized formats such as X12.\n\n\
\  Rather than actually running a command, you can use the [--generate-cli-skeleton] parameter \
 with any API call to generate and display a parameter template. You can then use the generated \
 template to customize and use as input on a later command. For details, see {{: \
 https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-skeleton.html#cli-usage-skeleton-generate \
 }Generate and use a parameter skeleton file}.\n\n\
 b2bi client library built on EIO."]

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
