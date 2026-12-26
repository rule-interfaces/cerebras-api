public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64?
        public var completionTokensDetails: Cerebras.CompletionTokensDetails?
        public var promptTokens: Int64?
        public var promptTokensDetails: Cerebras.PromptTokensDetails?
        public var totalTokens: Int64?

        public init(
            completionTokens: Int64? = nil,
            completionTokensDetails: Cerebras.CompletionTokensDetails? = nil,
            promptTokens: Int64? = nil,
            promptTokensDetails: Cerebras.PromptTokensDetails? = nil,
            totalTokens: Int64? = nil
        ) {
            self.completionTokens = completionTokens
            self.completionTokensDetails = completionTokensDetails
            self.promptTokens = promptTokens
            self.promptTokensDetails = promptTokensDetails
            self.totalTokens = totalTokens
        }
    }
}
