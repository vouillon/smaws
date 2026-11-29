[@@@ocaml.text
"Amazon Transcribe offers three main types of batch transcription: {b Standard}, {b Medical}, and \
 {b Call Analytics}.\n\n\
\ \n\
 {ul {- {b Standard transcriptions} are the most common option. Refer to for details.} {- {b \
 Medical transcriptions} are tailored to medical professionals and incorporate medical terms. A \
 common use case for this service is transcribing doctor-patient dialogue into after-visit notes. \
 Refer to for details.} {- {b Call Analytics transcriptions} are designed for use with call center \
 audio on two different channels; if you're looking for insight into customer service calls, use \
 this option. Refer to for details.}}\n\n\
 Transcribe client library built on EIO."]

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
