public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelPricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String

        public init(completion: String, prompt: String) {
            self.completion = completion
            self.prompt = prompt
        }
    }
}
