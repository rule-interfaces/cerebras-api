public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLimits: Hashable, Sendable, JSON.Coded {
        public var maxCompletionTokens: Int64
        public var maxContextLength: Int64
        public var requestsPerMinute: Int64?
        public var tokensPerMinute: Int64?

        public init(maxCompletionTokens: Int64, maxContextLength: Int64, requestsPerMinute: Int64? = nil, tokensPerMinute: Int64? = nil) {
            self.maxCompletionTokens = maxCompletionTokens
            self.maxContextLength = maxContextLength
            self.requestsPerMinute = requestsPerMinute
            self.tokensPerMinute = tokensPerMinute
        }
    }
}
