public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.AssistantToolCallFunction
        public var id: String
        public var type: String
        public var index: Int64?

        public init(function: Cerebras.AssistantToolCallFunction, id: String, type: String, index: Int64? = nil) {
            self.function = function
            self.id = id
            self.type = type
            self.index = index
        }
    }
}
