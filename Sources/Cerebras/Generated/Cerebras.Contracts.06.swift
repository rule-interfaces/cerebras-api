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

extension CerebrasContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: CerebrasContracts.API.V1.Completions.Request.CreateHeaders,
                _ request: CerebrasContracts.API.V1.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Async.Sequence.Witness<Cerebras.CompletionResponse, Cerebras.Failure>
            func create(
                _ headers: CerebrasContracts.API.V1.Completions.Request.CreateHeaders,
                _ request: CerebrasContracts.API.V1.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Cerebras.CreateCompletionResponse
        }
    }
}

extension CerebrasContracts.API.V1.Completions: HTTP.Interface {}

extension CerebrasContracts.API.V1.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Header.record(CerebrasContracts.API.V1.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(CerebrasContracts.API.V1.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension CerebrasContracts.API.V1.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Cerebras.CompletionResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(CerebrasContracts.API.V1.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(CerebrasContracts.API.V1.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension CerebrasContracts.API.V1.Completions {
    public enum Request {}
}

extension CerebrasContracts.API.V1.Completions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xDelayTime: Double?

        public init(xDelayTime: Double? = nil) {
            self.xDelayTime = xDelayTime
        }
    }
}

extension CerebrasContracts.API.V1.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var prompt: CerebrasContracts.API.V1.Completions.Request.Create.Prompt
        public var bestOf: Int64?
        public var echo: Bool?
        public var frequencyPenalty: Double?
        public var grammarRoot: String?
        public var logitBias: [String: Double]?
        public var logprobs: Int64?
        public var maxTokens: Int64?
        public var minTokens: Int64?
        public var n: Int64?
        public var presencePenalty: Double?
        public var promptCacheKey: String?
        public var reasoningFormat: CerebrasContracts.API.V1.Completions.Request.Create.ReasoningFormat?
        public var returnRawTokens: Bool?
        public var seed: Int64?
        public var stop: CerebrasContracts.API.V1.Completions.Request.Create.Stop?
        public var streamOptions: Cerebras.StreamOptions?
        public var suffix: String?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?

        public init(
            model: String,
            prompt: CerebrasContracts.API.V1.Completions.Request.Create.Prompt,
            bestOf: Int64? = nil,
            echo: Bool? = nil,
            frequencyPenalty: Double? = nil,
            grammarRoot: String? = nil,
            logitBias: [String: Double]? = nil,
            logprobs: Int64? = nil,
            maxTokens: Int64? = nil,
            minTokens: Int64? = nil,
            n: Int64? = nil,
            presencePenalty: Double? = nil,
            promptCacheKey: String? = nil,
            reasoningFormat: CerebrasContracts.API.V1.Completions.Request.Create.ReasoningFormat? = nil,
            returnRawTokens: Bool? = nil,
            seed: Int64? = nil,
            stop: CerebrasContracts.API.V1.Completions.Request.Create.Stop? = nil,
            streamOptions: Cerebras.StreamOptions? = nil,
            suffix: String? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.prompt = prompt
            self.bestOf = bestOf
            self.echo = echo
            self.frequencyPenalty = frequencyPenalty
            self.grammarRoot = grammarRoot
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxTokens = maxTokens
            self.minTokens = minTokens
            self.n = n
            self.presencePenalty = presencePenalty
            self.promptCacheKey = promptCacheKey
            self.reasoningFormat = reasoningFormat
            self.returnRawTokens = returnRawTokens
            self.seed = seed
            self.stop = stop
            self.streamOptions = streamOptions
            self.suffix = suffix
            self.temperature = temperature
            self.topP = topP
            self.user = user
        }
    }
}

extension CerebrasContracts.API.V1.Completions.Request.CreateHeaders {
    public static var names: [String] { ["X-delay-time"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xDelayTime: values.xDelayTime)
    }

    public var values: Values { .init(xDelayTime: xDelayTime) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CerebrasContracts.API.V1.Completions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-delay-time")
        public var xDelayTime: Double?

        public init(xDelayTime: Double? = nil) {
            self.xDelayTime = xDelayTime
        }
    }
}

extension CerebrasContracts.API.V1.Completions.Request.Create.Prompt {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerLists(try JSON.Array(JSON.Array(Int64.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .integerLists(let value): try JSON.Array(JSON.Array(Int64.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CerebrasContracts.API.V1.Completions.Request.Create.ReasoningFormat {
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

extension CerebrasContracts.API.V1.Completions.Request.Create.Stop {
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

extension CerebrasContracts.API.V1.Completions.Request.Create {
    public enum Prompt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case integerList([Int64])
        indirect case integerLists([[Int64]])
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Completions.Request.Create {
    public enum ReasoningFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case parsed
        case textParsed
        case raw
        case hidden
        case other(String)
    }
}

extension CerebrasContracts.API.V1.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
