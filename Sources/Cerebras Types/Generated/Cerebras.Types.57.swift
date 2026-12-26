public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessage: Hashable, Sendable, JSON.Coded {
        public var role: Cerebras.ChatCompletionResponseMessage.Role
        public var content: String?
        public var reasoning: String?
        public var toolCalls: [Cerebras.ChunkAssistantToolCall]?

        public init(role: Cerebras.ChatCompletionResponseMessage.Role, content: String? = nil, reasoning: String? = nil, toolCalls: [Cerebras.ChunkAssistantToolCall]? = nil) {
            self.role = role
            self.content = content
            self.reasoning = reasoning
            self.toolCalls = toolCalls
        }
    }
}

extension Cerebras.ChatCompletionResponseMessage.Role {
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

extension Cerebras.ChatCompletionResponseMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistant
        case user
        case system
        case tool
        case other(String)
    }
}
