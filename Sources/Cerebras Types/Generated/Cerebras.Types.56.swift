public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionLogProbs: Hashable, Sendable, JSON.Coded {
        public var textOffset: [Int64]?
        public var tokenLogprobs: [Double]?
        public var tokens: [String]?
        public var topLogprobs: [[String: Double]]?

        public init(textOffset: [Int64]? = nil, tokenLogprobs: [Double]? = nil, tokens: [String]? = nil, topLogprobs: [[String: Double]]? = nil) {
            self.textOffset = textOffset
            self.tokenLogprobs = tokenLogprobs
            self.tokens = tokens
            self.topLogprobs = topLogprobs
        }
    }
}
