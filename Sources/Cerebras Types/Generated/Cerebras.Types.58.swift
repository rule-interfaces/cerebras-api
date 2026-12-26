public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkAssistantToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.ChunkAssistantToolCallFunction
        public let type: Cerebras.ChunkAssistantToolCall.TypeValue
        public var id: String?
        public var index: Int64?

        public init(function: Cerebras.ChunkAssistantToolCallFunction, id: String? = nil, index: Int64? = nil) {
            self.function = function
            self.id = id
            self.index = index
            self.type = .function
        }

        private init(function: Cerebras.ChunkAssistantToolCallFunction, type: Cerebras.ChunkAssistantToolCall.TypeValue, id: String?, index: Int64?) {
            self.function = function
            self.type = type
            self.id = id
            self.index = index
        }
    }
}

extension Cerebras.ChunkAssistantToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ChunkAssistantToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
