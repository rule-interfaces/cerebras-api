import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageRequest: Hashable, Sendable, JSON.Coded {
        @Absent(Cerebras.AssistantMessageRequest.Role.assistant)
        public let role: Cerebras.AssistantMessageRequest.Role
        public var content: Cerebras.AssistantMessageRequest.Content?
        public var name: String?
        public var reasoning: Cerebras.AssistantMessageRequest.Reasoning?
        public var toolCalls: [Cerebras.AssistantToolCall]?

        public init(
            content: Cerebras.AssistantMessageRequest.Content? = nil,
            name: String? = nil,
            reasoning: Cerebras.AssistantMessageRequest.Reasoning? = nil,
            toolCalls: [Cerebras.AssistantToolCall]? = nil
        ) {
            self.content = content
            self.name = name
            self.reasoning = reasoning
            self.toolCalls = toolCalls
            self.role = .assistant
        }

        private init(
            role: Cerebras.AssistantMessageRequest.Role,
            content: Cerebras.AssistantMessageRequest.Content?,
            name: String?,
            reasoning: Cerebras.AssistantMessageRequest.Reasoning?,
            toolCalls: [Cerebras.AssistantToolCall]?
        ) {
            self.role = role
            self.content = content
            self.name = name
            self.reasoning = reasoning
            self.toolCalls = toolCalls
        }
    }
}

extension Cerebras.AssistantMessageRequest.Content {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.TextContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.TextContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.AssistantMessageRequest.Reasoning {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cerebras.TextContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cerebras.TextContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cerebras.AssistantMessageRequest.Role {
    public var description: String { rawValue }
}

extension Cerebras.AssistantMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.TextContent])
        case other(JSON)
    }
}

extension Cerebras.AssistantMessageRequest {
    public enum Reasoning: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.TextContent])
        case other(JSON)
    }
}

extension Cerebras.AssistantMessageRequest {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
