public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterPricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String
        public var image: String?
        public var inputCacheRead: String?
        public var inputCacheWrite: String?
        public var request: String?

        public init(completion: String, prompt: String, image: String? = nil, inputCacheRead: String? = nil, inputCacheWrite: String? = nil, request: String? = nil) {
            self.completion = completion
            self.prompt = prompt
            self.image = image
            self.inputCacheRead = inputCacheRead
            self.inputCacheWrite = inputCacheWrite
            self.request = request
        }
    }
}
