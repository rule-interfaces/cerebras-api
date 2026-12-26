public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogProbs: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.bytes = bytes
        }
    }
}
