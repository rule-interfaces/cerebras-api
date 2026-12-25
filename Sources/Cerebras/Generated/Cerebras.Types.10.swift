public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageRequest: Hashable, Sendable, JSON.Coded {
        public var content: Cerebras.AssistantMessageRequest.Content?
        public var name: String?
        public var reasoning: Cerebras.AssistantMessageRequest.Reasoning?
        public var role: String?
        public var toolCalls: [Cerebras.AssistantToolCall]?

        public init(
            content: Cerebras.AssistantMessageRequest.Content? = nil,
            name: String? = nil,
            reasoning: Cerebras.AssistantMessageRequest.Reasoning? = nil,
            role: String? = nil,
            toolCalls: [Cerebras.AssistantToolCall]? = nil
        ) {
            self.content = content
            self.name = name
            self.reasoning = reasoning
            self.role = role
            self.toolCalls = toolCalls
        }
    }
}

extension Cerebras.AssistantMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.TextContent])
        case other(JSON)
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
}

extension Cerebras.AssistantMessageRequest {
    public enum Reasoning: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Cerebras.TextContent])
        case other(JSON)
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
}
