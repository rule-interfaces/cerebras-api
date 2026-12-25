import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Cerebras.API.V1.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Cerebras.API.V1.Chat.Completions.Request.CreateHeaders,
                _ request: Cerebras.API.V1.Chat.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Cerebras.CreateChatCompletionResponse
        }
    }
}

extension Cerebras.API.V1.Chat.Completions: HTTP.Interface {}

extension Cerebras.API.V1.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Header.record(Cerebras.API.V1.Chat.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(Cerebras.API.V1.Chat.Completions.Request.Create.self)
    }
}

extension Cerebras.API.V1.Chat.Completions {
    public enum Request {}
}

extension Cerebras.API.V1.Chat.Completions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xDelayTime: Double?

        public init(xDelayTime: Double? = nil) {
            self.xDelayTime = xDelayTime
        }

        public static var names: [String] { ["X-delay-time"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xDelayTime: values.xDelayTime)
        }

        public var values: Values { .init(xDelayTime: xDelayTime) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-delay-time")
            public var xDelayTime: Double?

            public init(xDelayTime: Double? = nil) {
                self.xDelayTime = xDelayTime
            }
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Cerebras.API.V1.Chat.Completions.Request.Create.Messages]
        public var model: String
        public var clearThinking: Bool?
        public var disableReasoning: Bool?
        public var frequencyPenalty: Double?
        public var logitBias: [String: Double]?
        public var logprobs: Bool?
        public var maxCompletionTokens: Int64?
        public var maxTokens: Int64?
        public var minCompletionTokens: Int64?
        public var minTokens: Int64?
        public var modelParameters: JSON?
        public var n: Int64?
        public var parallelToolCalls: Bool?
        public var prediction: Cerebras.Prediction?
        public var presencePenalty: Double?
        public var promptCacheKey: String?
        public var reasoningEffort: Cerebras.API.V1.Chat.Completions.Request.Create.ReasoningEffort?
        public var reasoningFormat: Cerebras.API.V1.Chat.Completions.Request.Create.ReasoningFormat?
        public var responseFormat: Cerebras.API.V1.Chat.Completions.Request.Create.ResponseFormat?
        public var seed: Int64?
        public var serviceTier: Cerebras.API.V1.Chat.Completions.Request.Create.ServiceTier?
        public var stop: Cerebras.API.V1.Chat.Completions.Request.Create.Stop?
        public var stream: Bool?
        public var streamOptions: Cerebras.StreamOptions?
        public var temperature: Double?
        public var toolChoice: Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice?
        public var tools: [Cerebras.Tool]?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var user: String?

        public init(
            messages: [Cerebras.API.V1.Chat.Completions.Request.Create.Messages],
            model: String,
            clearThinking: Bool? = nil,
            disableReasoning: Bool? = nil,
            frequencyPenalty: Double? = nil,
            logitBias: [String: Double]? = nil,
            logprobs: Bool? = nil,
            maxCompletionTokens: Int64? = nil,
            maxTokens: Int64? = nil,
            minCompletionTokens: Int64? = nil,
            minTokens: Int64? = nil,
            modelParameters: JSON? = nil,
            n: Int64? = nil,
            parallelToolCalls: Bool? = nil,
            prediction: Cerebras.Prediction? = nil,
            presencePenalty: Double? = nil,
            promptCacheKey: String? = nil,
            reasoningEffort: Cerebras.API.V1.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            reasoningFormat: Cerebras.API.V1.Chat.Completions.Request.Create.ReasoningFormat? = nil,
            responseFormat: Cerebras.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
            seed: Int64? = nil,
            serviceTier: Cerebras.API.V1.Chat.Completions.Request.Create.ServiceTier? = nil,
            stop: Cerebras.API.V1.Chat.Completions.Request.Create.Stop? = nil,
            stream: Bool? = nil,
            streamOptions: Cerebras.StreamOptions? = nil,
            temperature: Double? = nil,
            toolChoice: Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice? = nil,
            tools: [Cerebras.Tool]? = nil,
            topLogprobs: Int64? = nil,
            topP: Double? = nil,
            user: String? = nil
        ) {
            self.messages = messages
            self.model = model
            self.clearThinking = clearThinking
            self.disableReasoning = disableReasoning
            self.frequencyPenalty = frequencyPenalty
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxCompletionTokens = maxCompletionTokens
            self.maxTokens = maxTokens
            self.minCompletionTokens = minCompletionTokens
            self.minTokens = minTokens
            self.modelParameters = modelParameters
            self.n = n
            self.parallelToolCalls = parallelToolCalls
            self.prediction = prediction
            self.presencePenalty = presencePenalty
            self.promptCacheKey = promptCacheKey
            self.reasoningEffort = reasoningEffort
            self.reasoningFormat = reasoningFormat
            self.responseFormat = responseFormat
            self.seed = seed
            self.serviceTier = serviceTier
            self.stop = stop
            self.stream = stream
            self.streamOptions = streamOptions
            self.temperature = temperature
            self.toolChoice = toolChoice
            self.tools = tools
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.user = user
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum Messages: Hashable, Sendable, JSON.Coded {
        indirect case systemMessageRequest(Cerebras.SystemMessageRequest)
        indirect case developerMessageRequest(Cerebras.DeveloperMessageRequest)
        indirect case userMessageRequest(Cerebras.UserMessageRequest)
        indirect case assistantMessageRequest(Cerebras.AssistantMessageRequest)
        indirect case toolMessageRequest(Cerebras.ToolMessageRequest)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["role"] == .string("tool") { return .toolMessageRequest(try Cerebras.ToolMessageRequest.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("system") { return .systemMessageRequest(try Cerebras.SystemMessageRequest.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("developer") { return .developerMessageRequest(try Cerebras.DeveloperMessageRequest.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("user") { return .userMessageRequest(try Cerebras.UserMessageRequest.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("assistant") { return .assistantMessageRequest(try Cerebras.AssistantMessageRequest.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .systemMessageRequest(let value): try Cerebras.SystemMessageRequest.coder.json(value)
                    case .developerMessageRequest(let value): try Cerebras.DeveloperMessageRequest.coder.json(value)
                    case .userMessageRequest(let value): try Cerebras.UserMessageRequest.coder.json(value)
                    case .assistantMessageRequest(let value): try Cerebras.AssistantMessageRequest.coder.json(value)
                    case .toolMessageRequest(let value): try Cerebras.ToolMessageRequest.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .other(let value): value
            }
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum ReasoningFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case parsed
        case textParsed
        case raw
        case hidden
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "parsed": .parsed
                case "text_parsed": .textParsed
                case "raw": .raw
                case "hidden": .hidden
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .parsed: "parsed"
            case .textParsed: "text_parsed"
            case .raw: "raw"
            case .hidden: "hidden"
            case .other(let value): value
            }
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(Cerebras.ResponseFormatText)
        indirect case responseFormatJSONObject(Cerebras.ResponseFormatJSONObject)
        indirect case responseFormatJSONSchema(Cerebras.ResponseFormatJSONSchema)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJSONSchema(try Cerebras.ResponseFormatJSONSchema.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .responseFormatText(try Cerebras.ResponseFormatText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("json_object") { return .responseFormatJSONObject(try Cerebras.ResponseFormatJSONObject.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .responseFormatText(let value): try Cerebras.ResponseFormatText.coder.json(value)
                    case .responseFormatJSONObject(let value): try Cerebras.ResponseFormatJSONObject.coder.json(value)
                    case .responseFormatJSONSchema(let value): try Cerebras.ResponseFormatJSONSchema.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case `default`
        case flex
        case priority
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default": .`default`
                case "flex": .flex
                case "priority": .priority
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .`default`: "default"
            case .flex: "flex"
            case .priority: "priority"
            case .other(let value): value
            }
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Cerebras.API.V1.Chat.Completions.Request.Create {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice)
        indirect case choiceObject(Cerebras.ChoiceObject)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Cerebras.has(json, ["type", "function"]) { return .choiceObject(try Cerebras.ChoiceObject.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                        return .choice(try Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Cerebras.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice.coder.json(value)
                    case .choiceObject(let value): try Cerebras.ChoiceObject.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
