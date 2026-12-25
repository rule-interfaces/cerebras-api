public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionLogProbs: Hashable, Sendable, JSON.Coded {
        public var content: [Cerebras.LogProbsContent]?
        public var refusal: [Cerebras.LogProbsContent]?

        public init(content: [Cerebras.LogProbsContent]? = nil, refusal: [Cerebras.LogProbsContent]? = nil) {
            self.content = content
            self.refusal = refusal
        }
    }
}
