public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkAssistantToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.ChunkAssistantToolCallFunction
        public var type: String
        public var id: String?
        public var index: Int64?

        public init(function: Cerebras.ChunkAssistantToolCallFunction, type: String, id: String? = nil, index: Int64? = nil) {
            self.function = function
            self.type = type
            self.id = id
            self.index = index
        }
    }
}
