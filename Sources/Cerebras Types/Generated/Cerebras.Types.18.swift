public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tool: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.FunctionObject
        public var type: String

        public init(function: Cerebras.FunctionObject, type: String) {
            self.function = function
            self.type = type
        }
    }
}
