public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.AssistantToolCallFunction
        public var id: String
        public let type: Cerebras.AssistantToolCall.TypeValue
        public var index: Int64?

        public init(function: Cerebras.AssistantToolCallFunction, id: String, index: Int64? = nil) {
            self.function = function
            self.id = id
            self.index = index
            self.type = .function
        }

        private init(function: Cerebras.AssistantToolCallFunction, id: String, type: Cerebras.AssistantToolCall.TypeValue, index: Int64?) {
            self.function = function
            self.id = id
            self.type = type
            self.index = index
        }
    }
}

extension Cerebras.AssistantToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.AssistantToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
