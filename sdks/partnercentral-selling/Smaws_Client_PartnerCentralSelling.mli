[@@@ocaml.text
"{b AWS Partner Central API for Selling Reference Guide} \n\n\
\ This Amazon Web Services (AWS) Partner Central API reference is designed to help {{: \
 http://aws.amazon.com/partners/programs/ }AWS Partners} integrate Customer Relationship \
 Management (CRM) systems with AWS Partner Central. Partners can automate interactions with AWS \
 Partner Central, which helps to ensure effective engagements in joint business activities.\n\n\
\ The API provides standard AWS API functionality. Access it by either using API {{: \
 https://docs.aws.amazon.com/partner-central/latest/selling-api/API_Operations.html }Actions} or \
 by using an AWS SDK that's tailored to your programming language or platform. For more \
 information, see {{: http://aws.amazon.com/getting-started }Getting Started with AWS} and {{: \
 http://aws.amazon.com/developer/tools/ }Tools to Build on AWS}.\n\n\
\  {b Features offered by AWS Partner Central API} \n\n\
\ \n\
 {ol {- {b Opportunity management:} Manages coselling opportunities through API actions such as \
 {!module-CreateOpportunity}, {!module-UpdateOpportunity}, {!module-ListOpportunities}, \
 {!module-GetOpportunity}, and {!module-AssignOpportunity}.} {- {b AWS referral management:} \
 Manages referrals shared by AWS using actions such as {!module-ListEngagementInvitations}, \
 {!module-GetEngagementInvitation}, [StartEngagementByAcceptingInvitation], and \
 {!module-RejectEngagementInvitation}.} {- {b Entity association:} Associates related entities \
 such as {i AWS Products}, {i Partner Solutions}, and {i AWS Marketplace Private Offers} with \
 opportunities using the actions {!module-AssociateOpportunity}, and \
 {!module-DisassociateOpportunity}.} {- {b View AWS opportunity details:} Retrieves real-time \
 summaries of AWS opportunities using the [GetAWSOpportunitySummary] action.} {- {b List \
 solutions:} Provides list APIs for listing partner offers using {!module-ListSolutions}.} {- {b \
 Event subscription:} Subscribe to real-time opportunity updates through AWS EventBridge by using \
 actions such as {i Opportunity Created}, {i Opportunity Updated}, {i Engagement Invitation \
 Accepted}, {i Engagement Invitation Rejected}, and {i Engagement Invitation Created}.}}\n\n\
 PartnerCentral Selling client library built on EIO."]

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
