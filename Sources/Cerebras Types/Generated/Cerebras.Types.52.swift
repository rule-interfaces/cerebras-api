public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkResponseMessage: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var reasoning: String?
        public var role: Cerebras.ChunkResponseMessage.Role?
        public var tokens: [Int64]?
        public var toolCalls: [Cerebras.ChunkAssistantToolCall]?

        public init(content: String? = nil, reasoning: String? = nil, role: Cerebras.ChunkResponseMessage.Role? = nil, tokens: [Int64]? = nil, toolCalls: [Cerebras.ChunkAssistantToolCall]? = nil) {
            self.content = content
            self.reasoning = reasoning
            self.role = role
            self.tokens = tokens
            self.toolCalls = toolCalls
        }
    }
}

extension Cerebras.ChunkResponseMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assistant": .assistant
            case "user": .user
            case "system": .system
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assistant: "assistant"
        case .user: "user"
        case .system: "system"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Cerebras.ChunkResponseMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistant
        case user
        case system
        case tool
        case other(String)
    }
}
