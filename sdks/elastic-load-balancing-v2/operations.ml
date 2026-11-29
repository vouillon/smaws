open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CertificateNotFoundException of certificate_not_found_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `TooManyCertificatesException of too_many_certificates_exception
    | `DuplicateTagKeysException of duplicate_tag_keys_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception
    | `InvalidRevocationContentException of invalid_revocation_content_exception
    | `RevocationContentNotFoundException of revocation_content_not_found_exception
    | `TooManyTrustStoreRevocationEntriesException of
      too_many_trust_store_revocation_entries_exception
    | `ALPNPolicyNotSupportedException of alpn_policy_not_supported_exception
    | `DuplicateListenerException of duplicate_listener_exception
    | `IncompatibleProtocolsException of incompatible_protocols_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidLoadBalancerActionException of invalid_load_balancer_action_exception
    | `SSLPolicyNotFoundException of ssl_policy_not_found_exception
    | `TargetGroupAssociationLimitException of target_group_association_limit_exception
    | `TooManyActionsException of too_many_actions_exception
    | `TooManyListenersException of too_many_listeners_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyTargetsException of too_many_targets_exception
    | `TooManyUniqueTargetGroupsPerLoadBalancerException of
      too_many_unique_target_groups_per_load_balancer_exception
    | `TrustStoreNotReadyException of trust_store_not_ready_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception
    | `AllocationIdNotFoundException of allocation_id_not_found_exception
    | `AvailabilityZoneNotSupportedException of availability_zone_not_supported_exception
    | `DuplicateLoadBalancerNameException of duplicate_load_balancer_name_exception
    | `InvalidSchemeException of invalid_scheme_exception
    | `InvalidSecurityGroupException of invalid_security_group_exception
    | `InvalidSubnetException of invalid_subnet_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceInUseException of resource_in_use_exception
    | `SubnetNotFoundException of subnet_not_found_exception
    | `TooManyLoadBalancersException of too_many_load_balancers_exception
    | `PriorityInUseException of priority_in_use_exception
    | `TooManyRulesException of too_many_rules_exception
    | `TooManyTargetGroupsException of too_many_target_groups_exception
    | `DuplicateTargetGroupNameException of duplicate_target_group_name_exception
    | `CaCertificatesBundleNotFoundException of ca_certificates_bundle_not_found_exception
    | `DuplicateTrustStoreNameException of duplicate_trust_store_name_exception
    | `InvalidCaCertificatesBundleException of invalid_ca_certificates_bundle_exception
    | `TooManyTrustStoresException of too_many_trust_stores_exception
    | `DeleteAssociationSameAccountException of delete_association_same_account_exception
    | `TrustStoreAssociationNotFoundException of trust_store_association_not_found_exception
    | `TrustStoreInUseException of trust_store_in_use_exception
    | `InvalidTargetException of invalid_target_exception
    | `HealthUnavailableException of health_unavailable_exception
    | `RevocationIdNotFoundException of revocation_id_not_found_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `CapacityDecreaseRequestsLimitExceededException of
      capacity_decrease_requests_limit_exceeded_exception
    | `CapacityReservationPendingException of capacity_reservation_pending_exception
    | `CapacityUnitsLimitExceededException of capacity_units_limit_exceeded_exception
    | `InsufficientCapacityException of insufficient_capacity_exception
    | `PriorRequestNotCompleteException of prior_request_not_complete_exception ]

  let error_to_string = function
    | `CertificateNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#CertificateNotFoundException"
    | `ListenerNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#ListenerNotFoundException"
    | `TooManyCertificatesException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyCertificatesException"
    | `DuplicateTagKeysException _ ->
        "com.amazonaws.elasticloadbalancingv2#DuplicateTagKeysException"
    | `LoadBalancerNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#LoadBalancerNotFoundException"
    | `RuleNotFoundException _ -> "com.amazonaws.elasticloadbalancingv2#RuleNotFoundException"
    | `TargetGroupNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#TargetGroupNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.elasticloadbalancingv2#TooManyTagsException"
    | `TrustStoreNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#TrustStoreNotFoundException"
    | `InvalidRevocationContentException _ ->
        "com.amazonaws.elasticloadbalancingv2#InvalidRevocationContentException"
    | `RevocationContentNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#RevocationContentNotFoundException"
    | `TooManyTrustStoreRevocationEntriesException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyTrustStoreRevocationEntriesException"
    | `ALPNPolicyNotSupportedException _ ->
        "com.amazonaws.elasticloadbalancingv2#ALPNPolicyNotSupportedException"
    | `DuplicateListenerException _ ->
        "com.amazonaws.elasticloadbalancingv2#DuplicateListenerException"
    | `IncompatibleProtocolsException _ ->
        "com.amazonaws.elasticloadbalancingv2#IncompatibleProtocolsException"
    | `InvalidConfigurationRequestException _ ->
        "com.amazonaws.elasticloadbalancingv2#InvalidConfigurationRequestException"
    | `InvalidLoadBalancerActionException _ ->
        "com.amazonaws.elasticloadbalancingv2#InvalidLoadBalancerActionException"
    | `SSLPolicyNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#SSLPolicyNotFoundException"
    | `TargetGroupAssociationLimitException _ ->
        "com.amazonaws.elasticloadbalancingv2#TargetGroupAssociationLimitException"
    | `TooManyActionsException _ -> "com.amazonaws.elasticloadbalancingv2#TooManyActionsException"
    | `TooManyListenersException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyListenersException"
    | `TooManyRegistrationsForTargetIdException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyRegistrationsForTargetIdException"
    | `TooManyTargetsException _ -> "com.amazonaws.elasticloadbalancingv2#TooManyTargetsException"
    | `TooManyUniqueTargetGroupsPerLoadBalancerException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyUniqueTargetGroupsPerLoadBalancerException"
    | `TrustStoreNotReadyException _ ->
        "com.amazonaws.elasticloadbalancingv2#TrustStoreNotReadyException"
    | `UnsupportedProtocolException _ ->
        "com.amazonaws.elasticloadbalancingv2#UnsupportedProtocolException"
    | `AllocationIdNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#AllocationIdNotFoundException"
    | `AvailabilityZoneNotSupportedException _ ->
        "com.amazonaws.elasticloadbalancingv2#AvailabilityZoneNotSupportedException"
    | `DuplicateLoadBalancerNameException _ ->
        "com.amazonaws.elasticloadbalancingv2#DuplicateLoadBalancerNameException"
    | `InvalidSchemeException _ -> "com.amazonaws.elasticloadbalancingv2#InvalidSchemeException"
    | `InvalidSecurityGroupException _ ->
        "com.amazonaws.elasticloadbalancingv2#InvalidSecurityGroupException"
    | `InvalidSubnetException _ -> "com.amazonaws.elasticloadbalancingv2#InvalidSubnetException"
    | `OperationNotPermittedException _ ->
        "com.amazonaws.elasticloadbalancingv2#OperationNotPermittedException"
    | `ResourceInUseException _ -> "com.amazonaws.elasticloadbalancingv2#ResourceInUseException"
    | `SubnetNotFoundException _ -> "com.amazonaws.elasticloadbalancingv2#SubnetNotFoundException"
    | `TooManyLoadBalancersException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyLoadBalancersException"
    | `PriorityInUseException _ -> "com.amazonaws.elasticloadbalancingv2#PriorityInUseException"
    | `TooManyRulesException _ -> "com.amazonaws.elasticloadbalancingv2#TooManyRulesException"
    | `TooManyTargetGroupsException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyTargetGroupsException"
    | `DuplicateTargetGroupNameException _ ->
        "com.amazonaws.elasticloadbalancingv2#DuplicateTargetGroupNameException"
    | `CaCertificatesBundleNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#CaCertificatesBundleNotFoundException"
    | `DuplicateTrustStoreNameException _ ->
        "com.amazonaws.elasticloadbalancingv2#DuplicateTrustStoreNameException"
    | `InvalidCaCertificatesBundleException _ ->
        "com.amazonaws.elasticloadbalancingv2#InvalidCaCertificatesBundleException"
    | `TooManyTrustStoresException _ ->
        "com.amazonaws.elasticloadbalancingv2#TooManyTrustStoresException"
    | `DeleteAssociationSameAccountException _ ->
        "com.amazonaws.elasticloadbalancingv2#DeleteAssociationSameAccountException"
    | `TrustStoreAssociationNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#TrustStoreAssociationNotFoundException"
    | `TrustStoreInUseException _ -> "com.amazonaws.elasticloadbalancingv2#TrustStoreInUseException"
    | `InvalidTargetException _ -> "com.amazonaws.elasticloadbalancingv2#InvalidTargetException"
    | `HealthUnavailableException _ ->
        "com.amazonaws.elasticloadbalancingv2#HealthUnavailableException"
    | `RevocationIdNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#RevocationIdNotFoundException"
    | `ResourceNotFoundException _ ->
        "com.amazonaws.elasticloadbalancingv2#ResourceNotFoundException"
    | `CapacityDecreaseRequestsLimitExceededException _ ->
        "com.amazonaws.elasticloadbalancingv2#CapacityDecreaseRequestsLimitExceededException"
    | `CapacityReservationPendingException _ ->
        "com.amazonaws.elasticloadbalancingv2#CapacityReservationPendingException"
    | `CapacityUnitsLimitExceededException _ ->
        "com.amazonaws.elasticloadbalancingv2#CapacityUnitsLimitExceededException"
    | `InsufficientCapacityException _ ->
        "com.amazonaws.elasticloadbalancingv2#InsufficientCapacityException"
    | `PriorRequestNotCompleteException _ ->
        "com.amazonaws.elasticloadbalancingv2#PriorRequestNotCompleteException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CertificateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:certificate_not_found_exception_of_xml
        with
        | Ok s -> `CertificateNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ListenerNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:listener_not_found_exception_of_xml
        with
        | Ok s -> `ListenerNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyCertificates" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_certificates_exception_of_xml
        with
        | Ok s -> `TooManyCertificatesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateTagKeys" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_tag_keys_exception_of_xml
        with
        | Ok s -> `DuplicateTagKeysException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "LoadBalancerNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:load_balancer_not_found_exception_of_xml
        with
        | Ok s -> `LoadBalancerNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RuleNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:rule_not_found_exception_of_xml
        with
        | Ok s -> `RuleNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TargetGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:target_group_not_found_exception_of_xml
        with
        | Ok s -> `TargetGroupNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTags" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_tags_exception_of_xml
        with
        | Ok s -> `TooManyTagsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TrustStoreNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:trust_store_not_found_exception_of_xml
        with
        | Ok s -> `TrustStoreNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRevocationContent" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_revocation_content_exception_of_xml
        with
        | Ok s -> `InvalidRevocationContentException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RevocationContentNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:revocation_content_not_found_exception_of_xml
        with
        | Ok s -> `RevocationContentNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTrustStoreRevocationEntries" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_trust_store_revocation_entries_exception_of_xml
        with
        | Ok s -> `TooManyTrustStoreRevocationEntriesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ALPNPolicyNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:alpn_policy_not_supported_exception_of_xml
        with
        | Ok s -> `ALPNPolicyNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateListener" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_listener_exception_of_xml
        with
        | Ok s -> `DuplicateListenerException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IncompatibleProtocols" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:incompatible_protocols_exception_of_xml
        with
        | Ok s -> `IncompatibleProtocolsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidConfigurationRequest" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_configuration_request_exception_of_xml
        with
        | Ok s -> `InvalidConfigurationRequestException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidLoadBalancerAction" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_load_balancer_action_exception_of_xml
        with
        | Ok s -> `InvalidLoadBalancerActionException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SSLPolicyNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:ssl_policy_not_found_exception_of_xml
        with
        | Ok s -> `SSLPolicyNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TargetGroupAssociationLimit" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:target_group_association_limit_exception_of_xml
        with
        | Ok s -> `TargetGroupAssociationLimitException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyActions" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_actions_exception_of_xml
        with
        | Ok s -> `TooManyActionsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyListeners" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_listeners_exception_of_xml
        with
        | Ok s -> `TooManyListenersException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyRegistrationsForTargetId" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_registrations_for_target_id_exception_of_xml
        with
        | Ok s -> `TooManyRegistrationsForTargetIdException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTargets" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_targets_exception_of_xml
        with
        | Ok s -> `TooManyTargetsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyUniqueTargetGroupsPerLoadBalancer" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_unique_target_groups_per_load_balancer_exception_of_xml
        with
        | Ok s -> `TooManyUniqueTargetGroupsPerLoadBalancerException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TrustStoreNotReady" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:trust_store_not_ready_exception_of_xml
        with
        | Ok s -> `TrustStoreNotReadyException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnsupportedProtocol" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unsupported_protocol_exception_of_xml
        with
        | Ok s -> `UnsupportedProtocolException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "AllocationIdNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:allocation_id_not_found_exception_of_xml
        with
        | Ok s -> `AllocationIdNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "AvailabilityZoneNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:availability_zone_not_supported_exception_of_xml
        with
        | Ok s -> `AvailabilityZoneNotSupportedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateLoadBalancerName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_load_balancer_name_exception_of_xml
        with
        | Ok s -> `DuplicateLoadBalancerNameException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidScheme" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_scheme_exception_of_xml
        with
        | Ok s -> `InvalidSchemeException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSecurityGroup" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_security_group_exception_of_xml
        with
        | Ok s -> `InvalidSecurityGroupException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_exception_of_xml
        with
        | Ok s -> `InvalidSubnetException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OperationNotPermitted" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:operation_not_permitted_exception_of_xml
        with
        | Ok s -> `OperationNotPermittedException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_in_use_exception_of_xml
        with
        | Ok s -> `ResourceInUseException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubnetNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subnet_not_found_exception_of_xml
        with
        | Ok s -> `SubnetNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyLoadBalancers" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_load_balancers_exception_of_xml
        with
        | Ok s -> `TooManyLoadBalancersException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PriorityInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:priority_in_use_exception_of_xml
        with
        | Ok s -> `PriorityInUseException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyRules" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_rules_exception_of_xml
        with
        | Ok s -> `TooManyRulesException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTargetGroups" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_target_groups_exception_of_xml
        with
        | Ok s -> `TooManyTargetGroupsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateTargetGroupName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_target_group_name_exception_of_xml
        with
        | Ok s -> `DuplicateTargetGroupNameException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CaCertificatesBundleNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:ca_certificates_bundle_not_found_exception_of_xml
        with
        | Ok s -> `CaCertificatesBundleNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateTrustStoreName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_trust_store_name_exception_of_xml
        with
        | Ok s -> `DuplicateTrustStoreNameException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCaCertificatesBundle" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_ca_certificates_bundle_exception_of_xml
        with
        | Ok s -> `InvalidCaCertificatesBundleException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TooManyTrustStores" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:too_many_trust_stores_exception_of_xml
        with
        | Ok s -> `TooManyTrustStoresException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DeleteAssociationSameAccount" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:delete_association_same_account_exception_of_xml
        with
        | Ok s -> `DeleteAssociationSameAccountException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "AssociationNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:trust_store_association_not_found_exception_of_xml
        with
        | Ok s -> `TrustStoreAssociationNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TrustStoreInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:trust_store_in_use_exception_of_xml
        with
        | Ok s -> `TrustStoreInUseException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidTarget" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_target_exception_of_xml
        with
        | Ok s -> `InvalidTargetException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "HealthUnavailable" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:health_unavailable_exception_of_xml
        with
        | Ok s -> `HealthUnavailableException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "RevocationIdNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:revocation_id_not_found_exception_of_xml
        with
        | Ok s -> `RevocationIdNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_exception_of_xml
        with
        | Ok s -> `ResourceNotFoundException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CapacityDecreaseRequestLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:capacity_decrease_requests_limit_exceeded_exception_of_xml
        with
        | Ok s -> `CapacityDecreaseRequestsLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CapacityReservationPending" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:capacity_reservation_pending_exception_of_xml
        with
        | Ok s -> `CapacityReservationPendingException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CapacityUnitsLimitExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:capacity_units_limit_exceeded_exception_of_xml
        with
        | Ok s -> `CapacityUnitsLimitExceededException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_capacity_exception_of_xml
        with
        | Ok s -> `InsufficientCapacityException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PriorRequestNotComplete" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:prior_request_not_complete_exception_of_xml
        with
        | Ok s -> `PriorRequestNotCompleteException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error
end

module AddListenerCertificates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CertificateNotFoundException of certificate_not_found_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `TooManyCertificatesException of too_many_certificates_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_listener_certificates_input) -> [])
      ~input_serializer:(fun (request : add_listener_certificates_input) ->
        add_listener_certificates_input_to_query [] request)
      ~action:"AddListenerCertificates"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:add_listener_certificates_output_of_xml ~error_deserializer

  let request context (request : add_listener_certificates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_listener_certificates_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `DuplicateTagKeysException of duplicate_tag_keys_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_tags_input) -> [])
      ~input_serializer:(fun (request : add_tags_input) -> add_tags_input_to_query [] request)
      ~action:"AddTags" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:add_tags_output_of_xml ~error_deserializer

  let request context (request : add_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module AddTrustStoreRevocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidRevocationContentException of invalid_revocation_content_exception
    | `RevocationContentNotFoundException of revocation_content_not_found_exception
    | `TooManyTrustStoreRevocationEntriesException of
      too_many_trust_store_revocation_entries_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_trust_store_revocations_input) -> [])
      ~input_serializer:(fun (request : add_trust_store_revocations_input) ->
        add_trust_store_revocations_input_to_query [] request)
      ~action:"AddTrustStoreRevocations"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:add_trust_store_revocations_output_of_xml ~error_deserializer

  let request context (request : add_trust_store_revocations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_trust_store_revocations_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ALPNPolicyNotSupportedException of alpn_policy_not_supported_exception
    | `CertificateNotFoundException of certificate_not_found_exception
    | `DuplicateListenerException of duplicate_listener_exception
    | `IncompatibleProtocolsException of incompatible_protocols_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidLoadBalancerActionException of invalid_load_balancer_action_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `SSLPolicyNotFoundException of ssl_policy_not_found_exception
    | `TargetGroupAssociationLimitException of target_group_association_limit_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyActionsException of too_many_actions_exception
    | `TooManyCertificatesException of too_many_certificates_exception
    | `TooManyListenersException of too_many_listeners_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TooManyTargetsException of too_many_targets_exception
    | `TooManyUniqueTargetGroupsPerLoadBalancerException of
      too_many_unique_target_groups_per_load_balancer_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception
    | `TrustStoreNotReadyException of trust_store_not_ready_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_listener_input) -> [])
      ~input_serializer:(fun (request : create_listener_input) ->
        create_listener_input_to_query [] request)
      ~action:"CreateListener"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:create_listener_output_of_xml ~error_deserializer

  let request context (request : create_listener_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_listener_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLoadBalancer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AllocationIdNotFoundException of allocation_id_not_found_exception
    | `AvailabilityZoneNotSupportedException of availability_zone_not_supported_exception
    | `DuplicateLoadBalancerNameException of duplicate_load_balancer_name_exception
    | `DuplicateTagKeysException of duplicate_tag_keys_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidSchemeException of invalid_scheme_exception
    | `InvalidSecurityGroupException of invalid_security_group_exception
    | `InvalidSubnetException of invalid_subnet_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceInUseException of resource_in_use_exception
    | `SubnetNotFoundException of subnet_not_found_exception
    | `TooManyLoadBalancersException of too_many_load_balancers_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_load_balancer_input) -> [])
      ~input_serializer:(fun (request : create_load_balancer_input) ->
        create_load_balancer_input_to_query [] request)
      ~action:"CreateLoadBalancer"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:create_load_balancer_output_of_xml ~error_deserializer

  let request context (request : create_load_balancer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_load_balancer_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `IncompatibleProtocolsException of incompatible_protocols_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidLoadBalancerActionException of invalid_load_balancer_action_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `PriorityInUseException of priority_in_use_exception
    | `TargetGroupAssociationLimitException of target_group_association_limit_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyActionsException of too_many_actions_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyRulesException of too_many_rules_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TooManyTargetGroupsException of too_many_target_groups_exception
    | `TooManyTargetsException of too_many_targets_exception
    | `TooManyUniqueTargetGroupsPerLoadBalancerException of
      too_many_unique_target_groups_per_load_balancer_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_rule_input) -> [])
      ~input_serializer:(fun (request : create_rule_input) -> create_rule_input_to_query [] request)
      ~action:"CreateRule" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:create_rule_output_of_xml ~error_deserializer

  let request context (request : create_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTargetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `DuplicateTargetGroupNameException of duplicate_target_group_name_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TooManyTargetGroupsException of too_many_target_groups_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_target_group_input) -> [])
      ~input_serializer:(fun (request : create_target_group_input) ->
        create_target_group_input_to_query [] request)
      ~action:"CreateTargetGroup"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:create_target_group_output_of_xml ~error_deserializer

  let request context (request : create_target_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_target_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrustStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CaCertificatesBundleNotFoundException of ca_certificates_bundle_not_found_exception
    | `DuplicateTagKeysException of duplicate_tag_keys_exception
    | `DuplicateTrustStoreNameException of duplicate_trust_store_name_exception
    | `InvalidCaCertificatesBundleException of invalid_ca_certificates_bundle_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TooManyTrustStoresException of too_many_trust_stores_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_trust_store_input) -> [])
      ~input_serializer:(fun (request : create_trust_store_input) ->
        create_trust_store_input_to_query [] request)
      ~action:"CreateTrustStore"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:create_trust_store_output_of_xml ~error_deserializer

  let request context (request : create_trust_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trust_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `ResourceInUseException of resource_in_use_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_listener_input) -> [])
      ~input_serializer:(fun (request : delete_listener_input) ->
        delete_listener_input_to_query [] request)
      ~action:"DeleteListener"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:delete_listener_output_of_xml ~error_deserializer

  let request context (request : delete_listener_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_listener_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLoadBalancer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `ResourceInUseException of resource_in_use_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_load_balancer_input) -> [])
      ~input_serializer:(fun (request : delete_load_balancer_input) ->
        delete_load_balancer_input_to_query [] request)
      ~action:"DeleteLoadBalancer"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:delete_load_balancer_output_of_xml ~error_deserializer

  let request context (request : delete_load_balancer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_load_balancer_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `RuleNotFoundException of rule_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_rule_input) -> [])
      ~input_serializer:(fun (request : delete_rule_input) -> delete_rule_input_to_query [] request)
      ~action:"DeleteRule" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:delete_rule_output_of_xml ~error_deserializer

  let request context (request : delete_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSharedTrustStoreAssociation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `DeleteAssociationSameAccountException of delete_association_same_account_exception
    | `TrustStoreAssociationNotFoundException of trust_store_association_not_found_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_shared_trust_store_association_input) -> [])
      ~input_serializer:(fun (request : delete_shared_trust_store_association_input) ->
        delete_shared_trust_store_association_input_to_query [] request)
      ~action:"DeleteSharedTrustStoreAssociation"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:delete_shared_trust_store_association_output_of_xml ~error_deserializer

  let request context (request : delete_shared_trust_store_association_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_shared_trust_store_association_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTargetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error | `ResourceInUseException of resource_in_use_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_target_group_input) -> [])
      ~input_serializer:(fun (request : delete_target_group_input) ->
        delete_target_group_input_to_query [] request)
      ~action:"DeleteTargetGroup"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:delete_target_group_output_of_xml ~error_deserializer

  let request context (request : delete_target_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_target_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrustStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TrustStoreInUseException of trust_store_in_use_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_trust_store_input) -> [])
      ~input_serializer:(fun (request : delete_trust_store_input) ->
        delete_trust_store_input_to_query [] request)
      ~action:"DeleteTrustStore"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:delete_trust_store_output_of_xml ~error_deserializer

  let request context (request : delete_trust_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trust_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidTargetException of invalid_target_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deregister_targets_input) -> [])
      ~input_serializer:(fun (request : deregister_targets_input) ->
        deregister_targets_input_to_query [] request)
      ~action:"DeregisterTargets"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:deregister_targets_output_of_xml ~error_deserializer

  let request context (request : deregister_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_targets_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountLimits = struct
  type errors = [ | Smaws_Lib.Protocols.AwsQuery.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_account_limits_input) -> [])
      ~input_serializer:(fun (request : describe_account_limits_input) ->
        describe_account_limits_input_to_query [] request)
      ~action:"DescribeAccountLimits"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_account_limits_output_of_xml ~error_deserializer

  let request context (request : describe_account_limits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_limits_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_account_limits_input) (output : describe_account_limits_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_account_limits_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_account_limits_output) =
    match output.limits with Some items -> items | None -> []
end

module DescribeCapacityReservation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : describe_capacity_reservation_input) ->
        describe_capacity_reservation_input_to_query [] request)
      ~action:"DescribeCapacityReservation"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_capacity_reservation_output_of_xml ~error_deserializer

  let request context (request : describe_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeListenerAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_listener_attributes_input) -> [])
      ~input_serializer:(fun (request : describe_listener_attributes_input) ->
        describe_listener_attributes_input_to_query [] request)
      ~action:"DescribeListenerAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_listener_attributes_output_of_xml ~error_deserializer

  let request context (request : describe_listener_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_listener_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeListenerCertificates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_listener_certificates_input) -> [])
      ~input_serializer:(fun (request : describe_listener_certificates_input) ->
        describe_listener_certificates_input_to_query [] request)
      ~action:"DescribeListenerCertificates"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_listener_certificates_output_of_xml ~error_deserializer

  let request context (request : describe_listener_certificates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_listener_certificates_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_listener_certificates_input)
          (output : describe_listener_certificates_output)
        ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_listener_certificates_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_listener_certificates_output) =
    match output.certificates with Some items -> items | None -> []
end

module DescribeListeners = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_listeners_input) -> [])
      ~input_serializer:(fun (request : describe_listeners_input) ->
        describe_listeners_input_to_query [] request)
      ~action:"DescribeListeners"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_listeners_output_of_xml ~error_deserializer

  let request context (request : describe_listeners_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_listeners_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_listeners_input) (output : describe_listeners_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_listeners_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_listeners_output) =
    match output.listeners with Some items -> items | None -> []
end

module DescribeLoadBalancerAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_load_balancer_attributes_input) -> [])
      ~input_serializer:(fun (request : describe_load_balancer_attributes_input) ->
        describe_load_balancer_attributes_input_to_query [] request)
      ~action:"DescribeLoadBalancerAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_load_balancer_attributes_output_of_xml ~error_deserializer

  let request context (request : describe_load_balancer_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_load_balancer_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLoadBalancers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_load_balancers_input) -> [])
      ~input_serializer:(fun (request : describe_load_balancers_input) ->
        describe_load_balancers_input_to_query [] request)
      ~action:"DescribeLoadBalancers"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_load_balancers_output_of_xml ~error_deserializer

  let request context (request : describe_load_balancers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_load_balancers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_load_balancers_input) (output : describe_load_balancers_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_load_balancers_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_load_balancers_output) =
    match output.load_balancers with Some items -> items | None -> []
end

module DescribeRules = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_rules_input) -> [])
      ~input_serializer:(fun (request : describe_rules_input) ->
        describe_rules_input_to_query [] request)
      ~action:"DescribeRules"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_rules_output_of_xml ~error_deserializer

  let request context (request : describe_rules_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rules_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_rules_input) (output : describe_rules_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_rules_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_rules_output) =
    match output.rules with Some items -> items | None -> []
end

module DescribeSSLPolicies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `SSLPolicyNotFoundException of ssl_policy_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_ssl_policies_input) -> [])
      ~input_serializer:(fun (request : describe_ssl_policies_input) ->
        describe_ssl_policies_input_to_query [] request)
      ~action:"DescribeSSLPolicies"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_ssl_policies_output_of_xml ~error_deserializer

  let request context (request : describe_ssl_policies_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ssl_policies_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_tags_input) -> [])
      ~input_serializer:(fun (request : describe_tags_input) ->
        describe_tags_input_to_query [] request)
      ~action:"DescribeTags"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_tags_output_of_xml ~error_deserializer

  let request context (request : describe_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTargetGroupAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_target_group_attributes_input) -> [])
      ~input_serializer:(fun (request : describe_target_group_attributes_input) ->
        describe_target_group_attributes_input_to_query [] request)
      ~action:"DescribeTargetGroupAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_target_group_attributes_output_of_xml ~error_deserializer

  let request context (request : describe_target_group_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_target_group_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTargetGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_target_groups_input) -> [])
      ~input_serializer:(fun (request : describe_target_groups_input) ->
        describe_target_groups_input_to_query [] request)
      ~action:"DescribeTargetGroups"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_target_groups_output_of_xml ~error_deserializer

  let request context (request : describe_target_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_target_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_target_groups_input) (output : describe_target_groups_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_target_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_target_groups_output) =
    match output.target_groups with Some items -> items | None -> []
end

module DescribeTargetHealth = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `HealthUnavailableException of health_unavailable_exception
    | `InvalidTargetException of invalid_target_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_target_health_input) -> [])
      ~input_serializer:(fun (request : describe_target_health_input) ->
        describe_target_health_input_to_query [] request)
      ~action:"DescribeTargetHealth"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_target_health_output_of_xml ~error_deserializer

  let request context (request : describe_target_health_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_target_health_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrustStoreAssociations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_trust_store_associations_input) -> [])
      ~input_serializer:(fun (request : describe_trust_store_associations_input) ->
        describe_trust_store_associations_input_to_query [] request)
      ~action:"DescribeTrustStoreAssociations"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_trust_store_associations_output_of_xml ~error_deserializer

  let request context (request : describe_trust_store_associations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trust_store_associations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_trust_store_associations_input)
          (output : describe_trust_store_associations_output)
        ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_trust_store_associations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_trust_store_associations_output) =
    match output.trust_store_associations with Some items -> items | None -> []
end

module DescribeTrustStoreRevocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RevocationIdNotFoundException of revocation_id_not_found_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_trust_store_revocations_input) -> [])
      ~input_serializer:(fun (request : describe_trust_store_revocations_input) ->
        describe_trust_store_revocations_input_to_query [] request)
      ~action:"DescribeTrustStoreRevocations"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_trust_store_revocations_output_of_xml ~error_deserializer

  let request context (request : describe_trust_store_revocations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trust_store_revocations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_trust_store_revocations_input)
          (output : describe_trust_store_revocations_output)
        ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_trust_store_revocations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_trust_store_revocations_output) =
    match output.trust_store_revocations with Some items -> items | None -> []
end

module DescribeTrustStores = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_trust_stores_input) -> [])
      ~input_serializer:(fun (request : describe_trust_stores_input) ->
        describe_trust_stores_input_to_query [] request)
      ~action:"DescribeTrustStores"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:describe_trust_stores_output_of_xml ~error_deserializer

  let request context (request : describe_trust_stores_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trust_stores_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_trust_stores_input) (output : describe_trust_stores_output) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_trust_stores_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_trust_stores_output) =
    match output.trust_stores with Some items -> items | None -> []
end

module GetResourcePolicy = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_resource_policy_input) -> [])
      ~input_serializer:(fun (request : get_resource_policy_input) ->
        get_resource_policy_input_to_query [] request)
      ~action:"GetResourcePolicy"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:get_resource_policy_output_of_xml ~error_deserializer

  let request context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrustStoreCaCertificatesBundle = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_trust_store_ca_certificates_bundle_input) -> [])
      ~input_serializer:(fun (request : get_trust_store_ca_certificates_bundle_input) ->
        get_trust_store_ca_certificates_bundle_input_to_query [] request)
      ~action:"GetTrustStoreCaCertificatesBundle"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:get_trust_store_ca_certificates_bundle_output_of_xml ~error_deserializer

  let request context (request : get_trust_store_ca_certificates_bundle_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_trust_store_ca_certificates_bundle_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrustStoreRevocationContent = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RevocationIdNotFoundException of revocation_id_not_found_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : get_trust_store_revocation_content_input) -> [])
      ~input_serializer:(fun (request : get_trust_store_revocation_content_input) ->
        get_trust_store_revocation_content_input_to_query [] request)
      ~action:"GetTrustStoreRevocationContent"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:get_trust_store_revocation_content_output_of_xml ~error_deserializer

  let request context (request : get_trust_store_revocation_content_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_trust_store_revocation_content_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCapacityReservation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CapacityDecreaseRequestsLimitExceededException of
      capacity_decrease_requests_limit_exceeded_exception
    | `CapacityReservationPendingException of capacity_reservation_pending_exception
    | `CapacityUnitsLimitExceededException of capacity_units_limit_exceeded_exception
    | `InsufficientCapacityException of insufficient_capacity_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `PriorRequestNotCompleteException of prior_request_not_complete_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_capacity_reservation_input) -> [])
      ~input_serializer:(fun (request : modify_capacity_reservation_input) ->
        modify_capacity_reservation_input_to_query [] request)
      ~action:"ModifyCapacityReservation"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_capacity_reservation_output_of_xml ~error_deserializer

  let request context (request : modify_capacity_reservation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_capacity_reservation_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpPools = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_ip_pools_input) -> [])
      ~input_serializer:(fun (request : modify_ip_pools_input) ->
        modify_ip_pools_input_to_query [] request)
      ~action:"ModifyIpPools"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_ip_pools_output_of_xml ~error_deserializer

  let request context (request : modify_ip_pools_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ip_pools_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyListener = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ALPNPolicyNotSupportedException of alpn_policy_not_supported_exception
    | `CertificateNotFoundException of certificate_not_found_exception
    | `DuplicateListenerException of duplicate_listener_exception
    | `IncompatibleProtocolsException of incompatible_protocols_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidLoadBalancerActionException of invalid_load_balancer_action_exception
    | `ListenerNotFoundException of listener_not_found_exception
    | `SSLPolicyNotFoundException of ssl_policy_not_found_exception
    | `TargetGroupAssociationLimitException of target_group_association_limit_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyActionsException of too_many_actions_exception
    | `TooManyCertificatesException of too_many_certificates_exception
    | `TooManyListenersException of too_many_listeners_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyTargetsException of too_many_targets_exception
    | `TooManyUniqueTargetGroupsPerLoadBalancerException of
      too_many_unique_target_groups_per_load_balancer_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception
    | `TrustStoreNotReadyException of trust_store_not_ready_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_listener_input) -> [])
      ~input_serializer:(fun (request : modify_listener_input) ->
        modify_listener_input_to_query [] request)
      ~action:"ModifyListener"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_listener_output_of_xml ~error_deserializer

  let request context (request : modify_listener_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_listener_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyListenerAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `ListenerNotFoundException of listener_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_listener_attributes_input) -> [])
      ~input_serializer:(fun (request : modify_listener_attributes_input) ->
        modify_listener_attributes_input_to_query [] request)
      ~action:"ModifyListenerAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_listener_attributes_output_of_xml ~error_deserializer

  let request context (request : modify_listener_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_listener_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyLoadBalancerAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_load_balancer_attributes_input) -> [])
      ~input_serializer:(fun (request : modify_load_balancer_attributes_input) ->
        modify_load_balancer_attributes_input_to_query [] request)
      ~action:"ModifyLoadBalancerAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_load_balancer_attributes_output_of_xml ~error_deserializer

  let request context (request : modify_load_balancer_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_load_balancer_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyRule = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `IncompatibleProtocolsException of incompatible_protocols_exception
    | `InvalidLoadBalancerActionException of invalid_load_balancer_action_exception
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `TargetGroupAssociationLimitException of target_group_association_limit_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyActionsException of too_many_actions_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyTargetsException of too_many_targets_exception
    | `TooManyUniqueTargetGroupsPerLoadBalancerException of
      too_many_unique_target_groups_per_load_balancer_exception
    | `UnsupportedProtocolException of unsupported_protocol_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_rule_input) -> [])
      ~input_serializer:(fun (request : modify_rule_input) -> modify_rule_input_to_query [] request)
      ~action:"ModifyRule" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:modify_rule_output_of_xml ~error_deserializer

  let request context (request : modify_rule_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_rule_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTargetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_target_group_input) -> [])
      ~input_serializer:(fun (request : modify_target_group_input) ->
        modify_target_group_input_to_query [] request)
      ~action:"ModifyTargetGroup"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_target_group_output_of_xml ~error_deserializer

  let request context (request : modify_target_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_target_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTargetGroupAttributes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_target_group_attributes_input) -> [])
      ~input_serializer:(fun (request : modify_target_group_attributes_input) ->
        modify_target_group_attributes_input_to_query [] request)
      ~action:"ModifyTargetGroupAttributes"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_target_group_attributes_output_of_xml ~error_deserializer

  let request context (request : modify_target_group_attributes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_target_group_attributes_input) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTrustStore = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `CaCertificatesBundleNotFoundException of ca_certificates_bundle_not_found_exception
    | `InvalidCaCertificatesBundleException of invalid_ca_certificates_bundle_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_trust_store_input) -> [])
      ~input_serializer:(fun (request : modify_trust_store_input) ->
        modify_trust_store_input_to_query [] request)
      ~action:"ModifyTrustStore"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:modify_trust_store_output_of_xml ~error_deserializer

  let request context (request : modify_trust_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_trust_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTargets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidTargetException of invalid_target_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyRegistrationsForTargetIdException of too_many_registrations_for_target_id_exception
    | `TooManyTargetsException of too_many_targets_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : register_targets_input) -> [])
      ~input_serializer:(fun (request : register_targets_input) ->
        register_targets_input_to_query [] request)
      ~action:"RegisterTargets"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:register_targets_output_of_xml ~error_deserializer

  let request context (request : register_targets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_targets_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveListenerCertificates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `OperationNotPermittedException of operation_not_permitted_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_listener_certificates_input) -> [])
      ~input_serializer:(fun (request : remove_listener_certificates_input) ->
        remove_listener_certificates_input_to_query [] request)
      ~action:"RemoveListenerCertificates"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:remove_listener_certificates_output_of_xml ~error_deserializer

  let request context (request : remove_listener_certificates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_listener_certificates_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `ListenerNotFoundException of listener_not_found_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `RuleNotFoundException of rule_not_found_exception
    | `TargetGroupNotFoundException of target_group_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_tags_input) -> [])
      ~input_serializer:(fun (request : remove_tags_input) -> remove_tags_input_to_query [] request)
      ~action:"RemoveTags" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:remove_tags_output_of_xml ~error_deserializer

  let request context (request : remove_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTrustStoreRevocations = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `RevocationIdNotFoundException of revocation_id_not_found_exception
    | `TrustStoreNotFoundException of trust_store_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_trust_store_revocations_input) -> [])
      ~input_serializer:(fun (request : remove_trust_store_revocations_input) ->
        remove_trust_store_revocations_input_to_query [] request)
      ~action:"RemoveTrustStoreRevocations"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:remove_trust_store_revocations_output_of_xml ~error_deserializer

  let request context (request : remove_trust_store_revocations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_trust_store_revocations_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetIpAddressType = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidSubnetException of invalid_subnet_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_ip_address_type_input) -> [])
      ~input_serializer:(fun (request : set_ip_address_type_input) ->
        set_ip_address_type_input_to_query [] request)
      ~action:"SetIpAddressType"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:set_ip_address_type_output_of_xml ~error_deserializer

  let request context (request : set_ip_address_type_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_ip_address_type_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetRulePriorities = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `OperationNotPermittedException of operation_not_permitted_exception
    | `PriorityInUseException of priority_in_use_exception
    | `RuleNotFoundException of rule_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_rule_priorities_input) -> [])
      ~input_serializer:(fun (request : set_rule_priorities_input) ->
        set_rule_priorities_input_to_query [] request)
      ~action:"SetRulePriorities"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:set_rule_priorities_output_of_xml ~error_deserializer

  let request context (request : set_rule_priorities_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_rule_priorities_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetSecurityGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidSecurityGroupException of invalid_security_group_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_security_groups_input) -> [])
      ~input_serializer:(fun (request : set_security_groups_input) ->
        set_security_groups_input_to_query [] request)
      ~action:"SetSecurityGroups"
      ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/" ~service
      ~output_deserializer:set_security_groups_output_of_xml ~error_deserializer

  let request context (request : set_security_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_security_groups_input) =
    Smaws_Lib.Direct.call context operation request
end

module SetSubnets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsQuery.error
    | `AllocationIdNotFoundException of allocation_id_not_found_exception
    | `AvailabilityZoneNotSupportedException of availability_zone_not_supported_exception
    | `CapacityReservationPendingException of capacity_reservation_pending_exception
    | `InvalidConfigurationRequestException of invalid_configuration_request_exception
    | `InvalidSubnetException of invalid_subnet_exception
    | `LoadBalancerNotFoundException of load_balancer_not_found_exception
    | `SubnetNotFoundException of subnet_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match (Errors.error_deserializer error ~body : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : set_subnets_input) -> [])
      ~input_serializer:(fun (request : set_subnets_input) -> set_subnets_input_to_query [] request)
      ~action:"SetSubnets" ~xmlNamespace:"http://elasticloadbalancing.amazonaws.com/doc/2015-12-01/"
      ~service ~output_deserializer:set_subnets_output_of_xml ~error_deserializer

  let request context (request : set_subnets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : set_subnets_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_load_balancers_output (x : describe_load_balancers_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextMarker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_marker );
        ( "LoadBalancers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancers v)
            x.load_balancers );
      ]

  and jmespath_of_load_balancers (x : load_balancers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_load_balancer v) x)

  and jmespath_of_load_balancer (x : load_balancer) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IpamPools",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ipam_pools v) x.ipam_pools );
        ( "EnablePrefixForIpv6SourceNat",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_enable_prefix_for_ipv6_source_nat_enum v)
            x.enable_prefix_for_ipv6_source_nat );
        ( "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.enforce_security_group_inbound_rules_on_private_link_traffic );
        ( "CustomerOwnedIpv4Pool",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.customer_owned_ipv4_pool );
        ( "IpAddressType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ip_address_type v)
            x.ip_address_type );
        ( "SecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_security_groups v)
            x.security_groups );
        ( "AvailabilityZones",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zones v)
            x.availability_zones );
        ( "Type",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_type_enum v)
            x.type_ );
        ( "State",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_load_balancer_state v) x.state );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "Scheme",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_scheme_enum v)
            x.scheme );
        ( "LoadBalancerName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.load_balancer_name );
        ( "CreatedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_time );
        ( "CanonicalHostedZoneId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.canonical_hosted_zone_id );
        ( "DNSName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.dns_name );
        ( "LoadBalancerArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.load_balancer_arn );
      ]

  and jmespath_of_ipam_pools (x : ipam_pools) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Ipv4IpamPoolId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ipv4_ipam_pool_id );
      ]

  and jmespath_of_enable_prefix_for_ipv6_source_nat_enum
      (x : enable_prefix_for_ipv6_source_nat_enum) =
    Smaws_Lib.Jmespath.String (match x with OFF -> "off" | ON -> "on" | Unknown_value v -> v)

  and jmespath_of_ip_address_type (x : ip_address_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DUALSTACK_WITHOUT_PUBLIC_IPV4 -> "dualstack-without-public-ipv4"
      | DUALSTACK -> "dualstack"
      | IPV4 -> "ipv4"
      | Unknown_value v -> v)

  and jmespath_of_security_groups (x : security_groups) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_availability_zones (x : availability_zones) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_availability_zone v) x)

  and jmespath_of_availability_zone (x : availability_zone) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SourceNatIpv6Prefixes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_source_nat_ipv6_prefixes v)
            x.source_nat_ipv6_prefixes );
        ( "LoadBalancerAddresses",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_addresses v)
            x.load_balancer_addresses );
        ( "OutpostId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.outpost_id );
        ( "SubnetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.subnet_id );
        ( "ZoneName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.zone_name );
      ]

  and jmespath_of_source_nat_ipv6_prefixes (x : source_nat_ipv6_prefixes) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_load_balancer_addresses (x : load_balancer_addresses) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_load_balancer_address v) x)

  and jmespath_of_load_balancer_address (x : load_balancer_address) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IPv6Address",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.i_pv6_address
        );
        ( "PrivateIPv4Address",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.private_i_pv4_address );
        ( "AllocationId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.allocation_id
        );
        ( "IpAddress",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ip_address );
      ]

  and jmespath_of_load_balancer_type_enum (x : load_balancer_type_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | GATEWAY -> "gateway"
      | NETWORK -> "network"
      | APPLICATION -> "application"
      | Unknown_value v -> v)

  and jmespath_of_load_balancer_state (x : load_balancer_state) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
        ( "Code",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancer_state_enum v)
            x.code );
      ]

  and jmespath_of_load_balancer_state_enum (x : load_balancer_state_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "failed"
      | ACTIVE_IMPAIRED -> "active_impaired"
      | PROVISIONING -> "provisioning"
      | ACTIVE -> "active"
      | Unknown_value v -> v)

  and jmespath_of_load_balancer_scheme_enum (x : load_balancer_scheme_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INTERNAL -> "internal"
      | INTERNET_FACING -> "internet-facing"
      | Unknown_value v -> v)

  and jmespath_of_describe_target_health_output (x : describe_target_health_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TargetHealthDescriptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_health_descriptions v)
            x.target_health_descriptions );
      ]

  and jmespath_of_target_health_descriptions (x : target_health_descriptions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_target_health_description v) x)

  and jmespath_of_target_health_description (x : target_health_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "AdministrativeOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_administrative_override v)
            x.administrative_override );
        ( "AnomalyDetection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_anomaly_detection v)
            x.anomaly_detection );
        ( "TargetHealth",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_target_health v) x.target_health
        );
        ( "HealthCheckPort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.health_check_port );
        ( "Target",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_target_description v) x.target );
      ]

  and jmespath_of_administrative_override (x : administrative_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_administrative_override_reason_enum v)
            x.reason );
        ( "State",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_administrative_override_state_enum v)
            x.state );
      ]

  and jmespath_of_target_administrative_override_reason_enum
      (x : target_administrative_override_reason_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ZONAL_SHIFT_DELEGATED_TO_DNS -> "AdministrativeOverride.ZonalShiftDelegatedToDns"
      | ZONAL_SHIFT_ENGAGED -> "AdministrativeOverride.ZonalShiftActive"
      | NO_OVERRIDE_ENGAGED -> "AdministrativeOverride.NoOverride"
      | INTERNAL_ERROR -> "AdministrativeOverride.Unknown"
      | Unknown_value v -> v)

  and jmespath_of_target_administrative_override_state_enum
      (x : target_administrative_override_state_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ZONAL_SHIFT_DELEGATED_TO_DNS -> "zonal_shift_delegated_to_dns"
      | ZONAL_SHIFT_ACTIVE -> "zonal_shift_active"
      | NO_OVERRIDE -> "no_override"
      | UNKNOWN -> "unknown"
      | Unknown_value v -> v)

  and jmespath_of_anomaly_detection (x : anomaly_detection) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MitigationInEffect",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_mitigation_in_effect_enum v)
            x.mitigation_in_effect );
        ( "Result",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_anomaly_result_enum v) x.result_
        );
      ]

  and jmespath_of_mitigation_in_effect_enum (x : mitigation_in_effect_enum) =
    Smaws_Lib.Jmespath.String (match x with NO -> "no" | YES -> "yes" | Unknown_value v -> v)

  and jmespath_of_anomaly_result_enum (x : anomaly_result_enum) =
    Smaws_Lib.Jmespath.String
      (match x with NORMAL -> "normal" | ANOMALOUS -> "anomalous" | Unknown_value v -> v)

  and jmespath_of_target_health (x : target_health) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "Reason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_health_reason_enum v)
            x.reason );
        ( "State",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_target_health_state_enum v)
            x.state );
      ]

  and jmespath_of_target_health_reason_enum (x : target_health_reason_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | INTERNAL_ERROR -> "Elb.InternalError"
      | HEALTH_CHECK_DISABLED -> "Target.HealthCheckDisabled"
      | IP_UNUSABLE -> "Target.IpUnusable"
      | INVALID_STATE -> "Target.InvalidState"
      | DEREGISTRATION_IN_PROGRESS -> "Target.DeregistrationInProgress"
      | NOT_IN_USE -> "Target.NotInUse"
      | NOT_REGISTERED -> "Target.NotRegistered"
      | FAILED_HEALTH_CHECKS -> "Target.FailedHealthChecks"
      | TIMEOUT -> "Target.Timeout"
      | RESPONSE_CODE_MISMATCH -> "Target.ResponseCodeMismatch"
      | INITIAL_HEALTH_CHECKING -> "Elb.InitialHealthChecking"
      | REGISTRATION_IN_PROGRESS -> "Elb.RegistrationInProgress"
      | Unknown_value v -> v)

  and jmespath_of_target_health_state_enum (x : target_health_state_enum) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNAVAILABLE -> "unavailable"
      | DRAINING -> "draining"
      | UNUSED -> "unused"
      | UNHEALTHY_DRAINING -> "unhealthy.draining"
      | UNHEALTHY -> "unhealthy"
      | HEALTHY -> "healthy"
      | INITIAL -> "initial"
      | Unknown_value v -> v)

  and jmespath_of_target_description (x : target_description) =
    Smaws_Lib.Jmespath.Object
      [
        ( "QuicServerId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.quic_server_id
        );
        ( "AvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ("Id", Smaws_Lib.Jmespath.String x.id);
      ]

  let load_balancer_available =
    {
      Smaws_Lib.Waiter.name = "LoadBalancerAvailable";
      operation = DescribeLoadBalancers.operation;
      to_jmespath = jmespath_of_describe_load_balancers_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "LoadBalancers[].State.Code";
                  expected = "active";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "LoadBalancers[].State.Code";
                  expected = "provisioning";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "LoadBalancerNotFound";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_load_balancer_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait load_balancer_available input

  let load_balancer_exists =
    {
      Smaws_Lib.Waiter.name = "LoadBalancerExists";
      operation = DescribeLoadBalancers.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Succeeded true;
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "LoadBalancerNotFound";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_load_balancer_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait load_balancer_exists input

  let load_balancers_deleted =
    {
      Smaws_Lib.Waiter.name = "LoadBalancersDeleted";
      operation = DescribeLoadBalancers.operation;
      to_jmespath = jmespath_of_describe_load_balancers_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "LoadBalancers[].State.Code";
                  expected = "active";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "LoadBalancerNotFound";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_load_balancers_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait load_balancers_deleted input

  let target_deregistered =
    {
      Smaws_Lib.Waiter.name = "TargetDeregistered";
      operation = DescribeTargetHealth.operation;
      to_jmespath = jmespath_of_describe_target_health_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "InvalidTarget";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TargetHealthDescriptions[].TargetHealth.State";
                  expected = "unused";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_target_deregistered context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait target_deregistered input

  let target_in_service =
    {
      Smaws_Lib.Waiter.name = "TargetInService";
      operation = DescribeTargetHealth.operation;
      to_jmespath = jmespath_of_describe_target_health_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TargetHealthDescriptions[].TargetHealth.State";
                  expected = "healthy";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Retry;
            matcher = Smaws_Lib.Waiter.Error_type "InvalidInstance";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_target_in_service context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait target_in_service input
end
