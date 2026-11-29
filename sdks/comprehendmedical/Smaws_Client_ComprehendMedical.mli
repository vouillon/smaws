[@@@ocaml.text
"Amazon Comprehend Medical extracts structured information from unstructured clinical text. Use \
 these actions to gain insight in your documents. Amazon Comprehend Medical only detects entities \
 in English language texts. Amazon Comprehend Medical places limits on the sizes of files allowed \
 for different API operations. To learn more, see {{: \
 https://docs.aws.amazon.com/comprehend-medical/latest/dev/comprehendmedical-quotas.html \
 }Guidelines and quotas} in the {i Amazon Comprehend Medical Developer Guide}.\n\n\
 ComprehendMedical client library built on EIO."]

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
