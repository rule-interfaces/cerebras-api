public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatChunkChoice: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var delta: Cerebras.ChunkResponseMessage?
        public var finishReason: Cerebras.ChatChunkChoice.FinishReason?
        public var logprobs: Cerebras.ChatCompletionLogProbs?
        public var reasoningLogprobs: Cerebras.ChatCompletionLogProbs?
        public var text: String?
        public var tokens: [Int64]?

        public init(
            index: Int64,
            delta: Cerebras.ChunkResponseMessage? = nil,
            finishReason: Cerebras.ChatChunkChoice.FinishReason? = nil,
            logprobs: Cerebras.ChatCompletionLogProbs? = nil,
            reasoningLogprobs: Cerebras.ChatCompletionLogProbs? = nil,
            text: String? = nil,
            tokens: [Int64]? = nil
        ) {
            self.index = index
            self.delta = delta
            self.finishReason = finishReason
            self.logprobs = logprobs
            self.reasoningLogprobs = reasoningLogprobs
            self.text = text
            self.tokens = tokens
        }
    }
}

extension Cerebras.ChatChunkChoice.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "content_filter": .contentFilter
            case "tool_calls": .toolCalls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .contentFilter: "content_filter"
        case .toolCalls: "tool_calls"
        case .other(let value): value
        }
    }
}

extension Cerebras.ChatChunkChoice {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case contentFilter
        case toolCalls
        case other(String)
    }
}
