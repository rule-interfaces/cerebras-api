public import Async_Sequence
public import Cerebras_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CerebrasContracts.API.V1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders,
                _ request: CerebrasContracts.API.V1.Chat.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Async.Sequence.Witness<Cerebras.ChatChunkResponse, Cerebras.Failure>
            func create(
                _ headers: CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders,
                _ request: CerebrasContracts.API.V1.Chat.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Cerebras.CreateChatCompletionResponse
        }
    }
}

extension CerebrasContracts.API.V1.Chat.Completions: HTTP.Interface {}

extension CerebrasContracts.API.V1.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Header.record(CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(CerebrasContracts.API.V1.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Cerebras.ChatChunkResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(CerebrasContracts.API.V1.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension CerebrasContracts.API.V1.Chat.Completions {
    public enum Request {}
}

extension CerebrasContracts.API.V1.Chat.Completions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xDelayTime: Double?

        public init(xDelayTime: Double? = nil) {
            self.xDelayTime = xDelayTime
        }
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [CerebrasContracts.API.V1.Chat.Completions.Request.Create.Messages]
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
        public var reasoningEffort: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningEffort?
        public var reasoningFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningFormat?
        public var responseFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat?
        public var seed: Int64?
        public var serviceTier: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ServiceTier?
        public var stop: CerebrasContracts.API.V1.Chat.Completions.Request.Create.Stop?
        public var streamOptions: Cerebras.StreamOptions?
        public var temperature: Double?
        public var toolChoice: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice?
        public var tools: [Cerebras.Tool]?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var user: String?

        public init(
            messages: [CerebrasContracts.API.V1.Chat.Completions.Request.Create.Messages],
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
            reasoningEffort: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            reasoningFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningFormat? = nil,
            responseFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
            seed: Int64? = nil,
            serviceTier: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ServiceTier? = nil,
            stop: CerebrasContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
            streamOptions: Cerebras.StreamOptions? = nil,
            temperature: Double? = nil,
            toolChoice: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice? = nil,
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

extension CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders {
    public static var names: [String] { ["X-delay-time"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xDelayTime: values.xDelayTime)
    }

    public var values: Values { .init(xDelayTime: xDelayTime) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-delay-time")
        public var xDelayTime: Double?

        public init(xDelayTime: Double? = nil) {
            self.xDelayTime = xDelayTime
        }
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.Messages {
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

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningEffort {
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

    public var rawValue: String { description }

    public var description: String {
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

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningFormat {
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

    public var rawValue: String { description }

    public var description: String {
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

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try Cerebras.ResponseFormatJSONSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try Cerebras.ResponseFormatText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try Cerebras.ResponseFormatJSONObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseFormatText(let value): try Cerebras.ResponseFormatText.coder.json(value)
                case .responseFormatJsonObject(let value): try Cerebras.ResponseFormatJSONObject.coder.json(value)
                case .responseFormatJsonSchema(let value): try Cerebras.ResponseFormatJSONSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ServiceTier {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .flex: "flex"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.Stop {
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

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cerebras.has(json, ["type", "function"]) { return .choiceObject(try Cerebras.ChoiceObject.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice.coder.json(value)
                case .choiceObject(let value): try Cerebras.ChoiceObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum Messages: Hashable, Sendable, JSON.Coded {
        indirect case systemMessageRequest(Cerebras.SystemMessageRequest)
        indirect case developerMessageRequest(Cerebras.DeveloperMessageRequest)
        indirect case userMessageRequest(Cerebras.UserMessageRequest)
        indirect case assistantMessageRequest(Cerebras.AssistantMessageRequest)
        indirect case toolMessageRequest(Cerebras.ToolMessageRequest)
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum ReasoningFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case parsed
        case textParsed
        case raw
        case hidden
        case other(String)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(Cerebras.ResponseFormatText)
        indirect case responseFormatJsonObject(Cerebras.ResponseFormatJSONObject)
        indirect case responseFormatJsonSchema(Cerebras.ResponseFormatJSONSchema)
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case priority
        case other(String)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Chat.Completions.Request.Create {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice.Choice)
        indirect case choiceObject(Cerebras.ChoiceObject)
        case other(JSON)
    }
}
