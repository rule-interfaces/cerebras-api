public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterModelsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.OpenRouterModel]

        public init(data: [Cerebras.OpenRouterModel]) {
            self.data = data
        }
    }
}
