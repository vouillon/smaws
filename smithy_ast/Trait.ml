open Base

type serviceDetails = {
  sdkId : string;
  arnNamespace : string option;
  cloudFormationName : string option;
  cloudTrailEventSource : string option;
  endpointPrefix : string option;
}
[@@deriving show, equal]

type enumPair = { name : string option; value : string } [@@deriving show, equal]
type errorTraitType = Server | Client [@@deriving show, equal]

type arnReferenceDetails = {
  type_ : string option;
  service : string option;
  resource : string option;
}
[@@deriving show, equal]

type reference = { resource : string; service : string option } [@@deriving show, equal]

type clientEndpointDiscoveryDetails = { operation : string; error : string }
[@@deriving show, equal]

type awsQueryErrorDetails = { code : string; httpResponseCode : int option }
[@@deriving show, equal]

type externalDocumentationType = (string * string) list [@@deriving show, equal]

type staticContextParamValue =
  | StaticContextStringValue of string
  | StaticContextBooleanValue of bool
  | StaticContextStringListValue of string list
[@@deriving show, equal]

type staticContextParams = (string * staticContextParamValue) list [@@deriving show, equal]
type operationContextParam = { path : string } [@@deriving show, equal]
type operationContextParams = (string * operationContextParam) list [@@deriving show, equal]

type timestampFormat =
  | TimestampFormatDateTime
  | TimestampFormatEpochSeconds
  | TimestampFormatHttpDate
[@@deriving show, equal]

type httpRequestTest = {
  id : string;
  protocol : string;
  method_ : string;
  uri : string;
  host : string option;
  resolvedHost : string option;
  authScheme : string option;
  queryParams : string list option;
  forbidQueryParams : string list option;
  headers : (string * string) list option;
  forbidHeaders : string list option;
  body : string option;
  bodyMediaType : string option;
  params : Yojson.Safe.t option;
  vendorParams : Yojson.Safe.t option;
  vendorParamsShape : string option;
  documentation : string option;
  tags : string list option;
  appliesTo : [ `Client | `Server ] option;
}
[@@deriving show, equal]

type httpResponseTest = {
  id : string;
  protocol : string;
  code : int;
  headers : (string * string) list option;
  forbidHeaders : string list option;
  body : string option;
  bodyMediaType : string option;
  params : Yojson.Safe.t option;
  vendorParams : Yojson.Safe.t option;
  vendorParamsShape : string option;
  documentation : string option;
  tags : string list option;
  appliesTo : [ `Client | `Server ] option;
}
[@@deriving show, equal]

type smokeTestExpectation =
  | SmokeSuccess
  | SmokeFailure of string option  (** expected error shape *)
[@@deriving show, equal]

type smokeTest = {
  smokeId : string;
  smokeParams : Yojson.Safe.t;  (** the operation input, as JSON *)
  smokeRegion : string option;
  smokeUseDualstack : bool;
  smokeUseFips : bool;
  smokeUri : string option;
  smokeExpect : smokeTestExpectation;
}
[@@deriving show, equal]

type paginated = {
  inputToken : string option;
  outputToken : string option;  (** a path: members separated by dots *)
  items : string option;  (** a path *)
  pageSize : string option;
}
[@@deriving show, equal]
(** [smithy.api#paginated]. On a service, the defaults of its operations' traits. *)

type waiterComparator = StringEquals | BooleanEquals | AllStringEquals | AnyStringEquals
[@@deriving show, equal]

type waiterPathMatcher = { path : string; expected : string; comparator : waiterComparator }
[@@deriving show, equal]

type waiterMatcher =
  | MatchOutput of waiterPathMatcher
  | MatchInputOutput of waiterPathMatcher
  | MatchSuccess of bool
  | MatchErrorType of string  (** an error shape id or name *)
[@@deriving show, equal]

type waiterState = WaiterSuccess | WaiterFailure | WaiterRetry [@@deriving show, equal]
type waiterAcceptor = { state : waiterState; matcher : waiterMatcher } [@@deriving show, equal]

type waiter = {
  waiterName : string;
  waiterDocumentation : string option;
  acceptors : waiterAcceptor list;
  minDelay : int;  (** seconds, 2 by default *)
  maxDelay : int;  (** seconds, 120 by default *)
  deprecated : bool;
}
[@@deriving show, equal]
(** A waiter of [smithy.waiters#waitable]. *)

type t =
  | ApiTitleTrait of string
  | ApiXmlNamespaceTrait of string
  | AuthTrait
  | AwsApiArnReferenceTrait of arnReferenceDetails
  | AwsApiClientDiscoveredEndpointTrait
  | AwsApiClientEndpointDiscoveryTrait of clientEndpointDiscoveryDetails
  | AwsApiControlPlaneTrait
  | AwsApiDataPlaneTrait
  | AwsAuthSigV4Trait of string
  | AwsAuthUnsignedPayloadTrait
  | AwsCloudFormationCfnExcludePropertyTrait
  | AwsCloudFormationCfnMutabilityTrait
  | AwsCustomizationsS3UnwrappedXmlOutputTrait
  | AwsIamActionPermissionDescriptionTrait
  | AwsIamConditionKeysTrait
  | AwsIamDefineConditionKeysTrait
  | AwsIamRequiredActionsTrait
  | AwsProtocolAwsJson1_0Trait
  | AwsProtocolAwsJson1_1Trait
  | AwsProtocolAwsQueryCompatibleTrait
  | AwsProtocolAwsQueryErrorTrait of awsQueryErrorDetails
  | AwsProtocolAwsQueryTrait
  | AwsProtocolEc2QueryNameTrait of string
  | AwsProtocolEc2QueryTrait
  | AwsProtocolRestJson1Trait
  | AwsProtocolRestXmlTrait
  | AwsProtocolsHttpChecksumTrait
  | BoxTrait
  | CorsTrait
  | DefaultTrait of Yojson.Safe.t
  | AddedDefaultTrait
  | ClientOptionalTrait
  | DeprecatedTrait
  | DocumentationTrait of string
  | EndpointTrait
  | EnumTrait of enumPair list
  | EnumValueTrait of [ `String of string | `Int of int ]
  | ErrorTrait of errorTraitType
  | EventPayloadTrait
  | ExamplesTrait
  | ExternalDocumentationTrait of externalDocumentationType
  | HostLabelTrait
  | HttpChecksumRequiredTrait
  | HttpErrorTrait of int
  | HttpHeaderTrait
  | HttpLabelTrait
  | HttpPayloadTrait
  | HttpPrefixHeadersTrait of string
  | HttpQueryParams
  | HttpQueryTrait
  | HttpResponseCodeTrait
  | HttpTrait
  | IdempotencyTokenTrait
  | IdempotentTrait
  | InputTrait
  | JsonNameTrait of string
  | LengthTrait of int option * int option
  | MediaTypeTrait of string
  | OptionalAuthTrait
  | OutputTrait
  | PaginatedTrait of paginated
  | PatternTrait of string
  | RangeTrait of float option * float option
  | ReadonlyTrait
  | ReferencesTrait of reference list
  | RequiredTrait
  | RequiresLengthTrait
  | RequestCompressionTrait of string list
  | RetryableTrait of bool  (** [throttling] *)
  | RulesEndpointRuleSetTrait of Endpoint_rules.rule_set
  | RulesEndpointTests of Endpoint_rules.test_case list
  | RulesClientContextParams of Endpoint_rules.client_context_param list
  | RulesContextParam of string
  | RulesStaticContextParams of staticContextParams
  | RulesOperationContextParams of operationContextParams
  | SensitiveTrait
  | ServiceTrait of serviceDetails
  | SparseTrait
  | StreamingTrait
  | SuppressTrait
  | TagsTrait of string list
  | TimestampFormatTrait of timestampFormat
  | TestSmokeTests of smokeTest list
  | TestHttpResponseTests of httpResponseTest list
  | WaitableTrait of waiter list
  | XmlAttributeTrait
  | XmlFlattenedTrait
  | XmlNameTrait of string
  | PrivateTrait
  | TestHttpRequestTests of httpRequestTest list
  | IdRefTrait of {
      failWhenMissing : bool option;
      selector : string option;
      errorMessage : string option;
    }
  | UnspecifiedTrait of string * Yojson.Safe.t
[@@deriving show, equal]

let isEnumTrait trait = match trait with EnumTrait _ -> true | _ -> false
let isRequiredTrait trait = match trait with RequiredTrait -> true | _ -> false
let isSparseTrait trait = match trait with SparseTrait -> true | _ -> false
let isErrorTrait trait = match trait with ErrorTrait _ -> true | _ -> false
let isAwsApiServiceTrait trait = match trait with ServiceTrait _ -> true | _ -> false
let isTimestampFormatTrait trait = match trait with TimestampFormatTrait _ -> true | _ -> false
let isIdempotencyTokenTrait trait = match trait with IdempotencyTokenTrait -> true | _ -> false
let isInputTrait trait = match trait with InputTrait -> true | _ -> false
let isClientOptionalTrait trait = match trait with ClientOptionalTrait -> true | _ -> false
let isAddedDefaultTrait trait = match trait with AddedDefaultTrait -> true | _ -> false

let hasTrait traitsOption traitTest =
  Option.value ~default:false
    (Option.map
       ~f:(fun traits -> List.exists ~f:(fun trait -> traitTest trait) traits)
       traitsOption)

let findTrait traits traitsTest = traits |> List.find ~f:traitsTest

let extractTrait extractor traits =
  List.find_map_exn (traits |> Option.value ~default:[]) ~f:extractor

let extractServiceTrait = extractTrait (function ServiceTrait x -> Some x | _ -> None)
let extractDocumentationTrait = extractTrait (function DocumentationTrait x -> Some x | _ -> None)
