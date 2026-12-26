public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogProbsContent: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var topLogprobs: [Cerebras.TopLogProbs]
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, topLogprobs: [Cerebras.TopLogProbs], bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}
