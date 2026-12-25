public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceObject: Hashable, Sendable, JSON.Coded {
        public var function: Cerebras.ChoiceObjectFunction
        public var type: String

        public init(function: Cerebras.ChoiceObjectFunction, type: String) {
            self.function = function
            self.type = type
        }
    }
}
